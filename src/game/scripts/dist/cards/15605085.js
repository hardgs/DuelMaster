// GENERATED from 15605085.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15605085, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Inflict 500 damage to your opponent each time a face-up \"Genex\" monster you control is sent to the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Genex Solar" });
