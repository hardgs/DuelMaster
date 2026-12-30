// GENERATED from 12958919.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(12958919, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can inflict 300 damage to your opponent for each \"Skyblaster\" monster you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Phantom Skyblaster" });
