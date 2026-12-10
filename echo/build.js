const fs = require('node:fs/promises');
const path = require('node:path');
const catalog = require('./catalog.json');

const root = path.join(__dirname, '..');
const output = path.join(__dirname, 'build', 'lambda');
const game = path.join(output, 'game');

async function copySources(directory, extensions, recursive = false) {
  const entries = await fs.readdir(path.join(root, directory), { withFileTypes: true });
  await fs.mkdir(path.join(game, directory), { recursive: true });
  for (const entry of entries) {
    const relative = path.join(directory, entry.name);
    if (entry.isDirectory() && recursive) {
      await copySources(relative, extensions, true);
    } else if (entry.isFile() && extensions.some(ext => entry.name.endsWith(ext))) {
      await fs.copyFile(path.join(root, relative), path.join(game, relative));
    }
  }
}

async function build() {
  // Stage only this adapter, its dependencies and the selected stories.
  await fs.rm(output, { recursive: true, force: true });
  await fs.mkdir(game, { recursive: true });
  for (const file of ['index.js', 'engine.js', 'skill.js', 'store.js', 'turn.lua', 'catalog.json',
    'voice.js', 'speech.js']) {
    await fs.copyFile(path.join(__dirname, file), path.join(output, file));
  }
  await fs.cp(path.join(__dirname, 'node_modules'), path.join(output, 'node_modules'), { recursive: true });
  await fs.copyFile(path.join(root, 'LICENSE'), path.join(game, 'LICENSE'));
  await copySources('zilscript', ['.lua'], true);
  for (const library of Object.values(catalog)) {
    await copySources(library.rules, ['.zil', 'LICENSE-ZORK-MIT']);
    for (const { slug } of library.books) {
      await copySources(path.join(library.directory, slug), ['.zil', 'game.json']);
    }
  }
  console.log(`Lambda package staged in ${output}`);
}

build().catch(error => {
  console.error(error.message);
  process.exitCode = 1;
});
