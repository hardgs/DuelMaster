// Regenerates the protobuf JSON descriptor from proto/game.proto.
// The descriptor (src/websocket/protobuf-descriptor.json) is the single source of truth and is
// served to the browser at /protobuf-descriptor.json. The runtime loaders
// (src/websocket/protobuf.js and public/js/protobuf-loader.js) are hand-maintained and are
// NOT overwritten by this script.
import protobuf from 'protobufjs';
import { writeFileSync, mkdirSync } from 'fs';
import { dirname, resolve } from 'path';
import { fileURLToPath } from 'url';

const __dirname = dirname(fileURLToPath(import.meta.url));
const PROJECT_ROOT = resolve(__dirname, '..');

async function generate() {
  const root = await protobuf.load(resolve(PROJECT_ROOT, 'proto/game.proto'));
  const descriptorPath = resolve(PROJECT_ROOT, 'src/websocket/protobuf-descriptor.json');
  mkdirSync(dirname(descriptorPath), { recursive: true });
  writeFileSync(descriptorPath, JSON.stringify(root.toJSON(), null, 2));
  console.log('Descriptor written to:', descriptorPath);
}

generate().catch((err) => {
  console.error(err);
  process.exit(1);
});
