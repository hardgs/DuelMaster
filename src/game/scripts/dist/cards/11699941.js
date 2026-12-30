// GENERATED from 11699941.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11699941, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon it and equip it with this card.",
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
}, { name: "Karakuri Gama Oil" });
