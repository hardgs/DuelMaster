// GENERATED from 79387392.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(79387392, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon 2 \"Slime Tokens\" (Aqua/WATER/Level 1/ATK 500/DEF 500), also you cannot Normal or Special Summon monsters for the rest of this turn, except Divine-Beast monsters.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "me",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "me",
      }) : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "field",
            who: "me",
            kind: "monster",
            race: "Divine-Beast",
            attribute: "DIVINE",
            names: ["slime tokens"],
            exclude: "divine-beast monsters",
            level: 1,
            atk: 500,
            isToken: true,
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Reactor Slime" });
