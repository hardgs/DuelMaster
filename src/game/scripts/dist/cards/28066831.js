// GENERATED from 28066831.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(28066831, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon 1 WIND Psychic-Type monster with 1500 or less DEF from your Deck.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "battle",
        who: "me",
      })) ? kit_check_cond(g, {
        t: "and",
        c: [{
          t: "phase",
          phase: "battle",
          who: "me",
        }, {
          t: "phaseEnd",
        }],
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
            where: "deck",
            who: "me",
            kind: "monster",
            race: "Psychic",
            attribute: "WIND",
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
}, { name: "Gusto Thunbolt" });
