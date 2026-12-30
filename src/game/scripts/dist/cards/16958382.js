// GENERATED from 16958382.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16958382, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon that monster from the Extra Deck, also you can only attack with \"Malefic\" monsters for the rest of this turn.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Malefic Paradigm Dragon" });
