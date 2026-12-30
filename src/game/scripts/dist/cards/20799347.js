// GENERATED from 20799347.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(20799347, (c) => {
  c.ignition({
    range: ["grave"],
    description: "Special Summon this card as a Tuner, but banish it when it leaves the field, also for the rest of this turn",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "me",
          filter: {
            where: "field",
            who: "me",
            kind: "monster",
            race: "Psychic",
          },
          n: {
            min: 0,
            max: 0,
          },
        }, {
          t: "selfLocation",
          where: "grave",
        }],
      });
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
}, { name: "Virtual World Oto-Hime - Toutou" });
