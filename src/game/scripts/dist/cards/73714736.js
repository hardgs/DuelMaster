// GENERATED from 73714736.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(73714736, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Your opponent cannot activate cards or effects when you Normal Summon a FIRE Warrior monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "all",
        dur: "end_turn",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Special Summon 1 \"Flame Swordsman\" from your Extra Deck.",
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
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            names: ["flame swordsman"],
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
}, { name: "Flame Swordsrealm" });
