// GENERATED from 11654067.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11654067, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 1 \"Bomb Token\" (Pyro/FIRE/Level 1/ATK 1000/DEF 1000) to your opponent's field.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "opponent",
          where: "deck",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            attribute: "FIRE",
            names: ["bomb token"],
            level: 1,
            atk: 1000,
            isToken: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Fire Ejection" });
