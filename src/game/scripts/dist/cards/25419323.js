// GENERATED from 25419323.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25419323, (c) => {
  c.activate({
    range: ["grave"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "At the start of your opponent's Battle Phase: Pay half your LP; Special Summon 1 \"Dinomorphia Token\" (Dinosaur/DARK/Level 10/ATK 0/DEF 3000), and if you do, for the rest of this turn, while you control that Token in your Monster Zone, your opponent cannot target other monsters for attacks, except th",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Dinomorphia",
        atk: 0,
        def: 0,
        level: 10,
        attribute: "DARK",
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Dinomorphia Shell" });
