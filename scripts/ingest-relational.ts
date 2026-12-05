import { readFile, writeFile } from 'node:fs/promises';
import { buildRelationalDataset } from '../src/lib/relational/ingest';

const [input, output] = process.argv.slice(2);
if (!input || !output) throw new Error('Informe os arquivos de entrada e saída.');
const data = buildRelationalDataset(JSON.parse(await readFile(input, 'utf8')));
await writeFile(output, JSON.stringify(data, null, 2) + '\n');
process.stdout.write(`${data.metadata.version}: vínculos validados.\n`);
