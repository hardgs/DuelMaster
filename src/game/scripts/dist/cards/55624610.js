// GENERATED from 55624610.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55624610, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Destroy it and send 1 Tuner monster from your Deck to the Graveyard.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Scrap Hunter" });
