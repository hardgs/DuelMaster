// GENERATED from 18969888.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18969888, (c) => {
  c.continuous({
    range: ["monster", "spell", "field"],
    props: ["lock_all"],
    description: "Your opponent cannot activate cards or effects during the Battle Phase.",
  });
  c.ignition({
    range: ["monster"],
    description: "You can change all monsters on the field to Attack Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            pos: "attack",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "You can Special Summon this card from your GY",
    limit: {
      count: 1,
      per: "duel",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Sangenpai Transcendent Dragion" });
