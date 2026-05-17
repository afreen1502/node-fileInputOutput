// run `node index.js` in the terminal
import { readFile, writeFile } from 'fs/promises';
console.log(`Hello Node.js v${process.versions.node}!`);

// console.log(import.meta.url);
// console.log(process);

// const pathToFile = process.cwd() + '/index.html'; // WAY 1 -- absolute path
// const pathToFile = new URL('./index.html', import.meta.url); // WAY 2 -- relative path

const pathToFile = new URL('./index.html', import.meta.url).pathname; //relative path

const data = await readFile(pathToFile);
let template = data.toString();

const obj = {
  name: 'afreen',
  message: 'welcome!',
};

for (let [key, value] of Object.entries(obj)) {
  template = template.replace(`{${key}}`, value);
}

await writeFile(new URL('./output.html', import.meta.url).pathname, template);
