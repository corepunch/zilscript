const fs = require('node:fs/promises');
const path = require('node:path');
const { LuaFactory } = require('wasmoon');
const catalog = require('./catalog.json');

async function mountSources(factory, root, directory, extension) {
  const entries = await fs.readdir(path.join(root, directory), { withFileTypes: true });
  for (const entry of entries) {
    const relative = path.posix.join(directory, entry.name);
    if (entry.isDirectory() && directory.startsWith('zilscript')) {
      await mountSources(factory, root, relative, extension);
    } else if (entry.isFile() && entry.name.endsWith(extension)) {
      await factory.mountFile(relative, await fs.readFile(path.join(root, relative)));
    }
  }
}

async function createEngine(root) {
  const factory = new LuaFactory();
  await mountSources(factory, root, 'zilscript', '.lua');
  for (const library of Object.values(catalog)) {
    await mountSources(factory, root, library.rules, '.zil');
    for (const { slug } of library.books) {
      await mountSources(factory, root, `${library.directory}/${slug}`, '.zil');
    }
  }
  await factory.mountFile('turn.lua', await fs.readFile(path.join(__dirname, 'turn.lua')));

  return async function turn(book, seed, commands, command) {
    // Leave time for the saves read and write before Lambda's request deadline.
    const lua = await factory.createEngine({ enableProxy: false, functionTimeout: 5000 });
    try {
      await lua.doFile('turn.lua');
      const play = lua.global.get('playTurn');
      const entry = `${book.directory}/${book.startFile.slice(0, -4)}`.replaceAll('/', '.');
      return play(entry, seed, commands, command ?? undefined);
    } finally {
      lua.global.close();
    }
  };
}

module.exports = { createEngine };
