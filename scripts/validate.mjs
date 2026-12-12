import fs from 'node:fs';
import path from 'node:path';
import os from 'node:os';
import { execFileSync } from 'node:child_process';

const root = process.cwd();
const skillDir = path.join(root, 'skills', 'tanglish-testing-buddy');
const errors = [];

function assert(cond, msg) {
  if (!cond) errors.push(msg);
}

// 1. Validate SKILL.md frontmatter
const skillMdPath = path.join(skillDir, 'SKILL.md');
const skillMd = fs.readFileSync(skillMdPath, 'utf8');
const fmMatch = skillMd.match(/^---\r?\n([\s\S]*?)\r?\n---/);
assert(fmMatch, 'SKILL.md is missing YAML frontmatter');
if (fmMatch) {
  assert(/^name:\s*tanglish-testing-buddy\s*$/m.test(fmMatch[1]), 'SKILL.md frontmatter missing valid name');
  assert(/^description:\s*\S+/m.test(fmMatch[1]), 'SKILL.md frontmatter missing description');
}

// 2. Validate JSON files
for (const rel of [
  'skills/tanglish-testing-buddy/templates/package.json',
  'skills/tanglish-testing-buddy/templates/report-schema.json',
]) {
  try {
    JSON.parse(fs.readFileSync(path.join(root, rel), 'utf8'));
  } catch (err) {
    errors.push(`Invalid JSON in ${rel}: ${err.message}`);
  }
}

// 3. Validate Markdown code fences & local relative links
function walkMd(dir) {
  let results = [];
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    const full = path.join(dir, entry.name);
    if (entry.isDirectory() && entry.name !== '.git' && entry.name !== 'node_modules') {
      results = results.concat(walkMd(full));
    } else if (entry.isFile() && entry.name.endsWith('.md')) {
      results.push(full);
    }
  }
  return results;
}

for (const mdPath of walkMd(root)) {
  const content = fs.readFileSync(mdPath, 'utf8');
  const fences = (content.match(/^```/gm) || []).length;
  assert(fences % 2 === 0, `Unclosed code fence in ${path.relative(root, mdPath)}`);

  const linkRegex = /\[[^\]]+\]\(([^)]+)\)/g;
  let match;
  while ((match = linkRegex.exec(content)) !== null) {
    const target = match[1].split('#')[0].trim();
    if (!target || /^(https?:|mailto:|#)/.test(target)) continue;
    const resolved = path.resolve(path.dirname(mdPath), target);
    assert(fs.existsSync(resolved), `Broken relative link "${target}" in ${path.relative(root, mdPath)}`);
  }
}

// 4. Validate references/ and templates/ mentioned in SKILL.md exist
const refMatches = skillMd.match(/`(references|templates)\/[a-zA-Z0-9._-]+`/g) || [];
for (const raw of refMatches) {
  const rel = raw.slice(1, -1);
  assert(fs.existsSync(path.join(skillDir, rel)), `Referenced file missing: skills/tanglish-testing-buddy/${rel}`);
}

// 5. Installer smoke test in isolated temp workspace
const tmpWork = fs.mkdtempSync(path.join(os.tmpdir(), 'ttb-install-test-'));
try {
  const isWin = process.platform === 'win32';
  const installedSkill = path.join(tmpWork, '.agent', 'skills', 'tanglish-testing-buddy');

  if (isWin) {
    const ps1 = path.join(root, 'setup.ps1');
    execFileSync('powershell', ['-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', ps1, '-WorkspaceOnly', '-DryRun'], { cwd: tmpWork, stdio: 'pipe' });
    assert(!fs.existsSync(installedSkill), 'DryRun should not create files');

    execFileSync('powershell', ['-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', ps1, '-WorkspaceOnly'], { cwd: tmpWork, stdio: 'pipe' });
    assert(fs.existsSync(path.join(installedSkill, 'SKILL.md')), 'WorkspaceOnly install failed');

    // Add stale file & verify custom modification blocks overwrite without -Force
    fs.writeFileSync(path.join(installedSkill, 'stale.txt'), 'custom');
    const out = execFileSync('powershell', ['-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', ps1, '-WorkspaceOnly'], { cwd: tmpWork, encoding: 'utf8' });
    assert(out.includes('Customized files detected'), 'Expected custom modification warning without -Force');
    assert(fs.existsSync(path.join(installedSkill, 'stale.txt')), 'Custom file should be preserved without -Force');

    // -Force should clean stale files
    execFileSync('powershell', ['-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', ps1, '-WorkspaceOnly', '-Force'], { cwd: tmpWork, stdio: 'pipe' });
    assert(!fs.existsSync(path.join(installedSkill, 'stale.txt')), 'Stale file should be removed on -Force upgrade');

    // -Uninstall should remove installed directory
    execFileSync('powershell', ['-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', ps1, '-WorkspaceOnly', '-Uninstall'], { cwd: tmpWork, stdio: 'pipe' });
    assert(!fs.existsSync(installedSkill), 'Uninstall should remove installed directory');
  } else {
    const sh = path.join(root, 'setup.sh');
    execFileSync('bash', [sh, '--workspace-only', '--dry-run'], { cwd: tmpWork, stdio: 'pipe' });
    assert(!fs.existsSync(installedSkill), '--dry-run should not create files');

    execFileSync('bash', [sh, '--workspace-only'], { cwd: tmpWork, stdio: 'pipe' });
    assert(fs.existsSync(path.join(installedSkill, 'SKILL.md')), '--workspace-only install failed');

    fs.writeFileSync(path.join(installedSkill, 'stale.txt'), 'custom');
    const out = execFileSync('bash', [sh, '--workspace-only'], { cwd: tmpWork, encoding: 'utf8' });
    assert(out.includes('Customized files detected'), 'Expected custom modification warning without --force');
    assert(fs.existsSync(path.join(installedSkill, 'stale.txt')), 'Custom file should be preserved without --force');

    execFileSync('bash', [sh, '--workspace-only', '--force'], { cwd: tmpWork, stdio: 'pipe' });
    assert(!fs.existsSync(path.join(installedSkill, 'stale.txt')), 'Stale file should be removed on --force upgrade');

    execFileSync('bash', [sh, '--workspace-only', '--uninstall'], { cwd: tmpWork, stdio: 'pipe' });
    assert(!fs.existsSync(installedSkill), '--uninstall should remove installed directory');
  }
} finally {
  fs.rmSync(tmpWork, { recursive: true, force: true });
}

if (errors.length > 0) {
  console.error('Validation failed:\n' + errors.map((e) => ` - ${e}`).join('\n'));
  process.exit(1);
}

console.log('All repository, frontmatter, link, schema, and installer checks passed.');
