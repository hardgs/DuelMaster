// GENERATED from 52628687.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52628687, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon that target in face-up Attack Position and equip it with this card.",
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
}, { name: "Spellbook of Life" });
