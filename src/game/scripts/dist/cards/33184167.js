// GENERATED from 33184167.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33184167, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Discard 1 card from your hand and declare 1 Type of monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Tribe-Infecting Virus" });
