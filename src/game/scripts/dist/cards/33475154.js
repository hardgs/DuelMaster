// GENERATED from 33475154.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(33475154, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon up to 3 Level 7 or lower \"Witchcrafter\" monsters with different Attributes from your hand and/or Deck, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Fusion Monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["witchcrafter"],
            exclude: "fusion monsters",
            levelMax: 7,
            isFusion: true,
          },
          n: {
            min: 0,
            max: 3,
          },
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Special Summon this card in Defense Position.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "end",
        who: "me",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "end",
        who: "me",
      }) : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "defense",
      });
    },
  });
}, { name: "Witchcrafter Madame Rilliona" });
