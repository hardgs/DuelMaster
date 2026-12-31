// GENERATED from 6766208.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(6766208, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If 3 or more \"D/D/D\" monsters are on the field, this card gains 3000 ATK.",
    stat: {
      atk: 3000,
    },
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If another \"D/D\" monster(s) is Normal or Special Summoned to your field while this monster is on the field (except during the Damage Step): You can target 1 \"D/D\" monster in your GY; Special Summon it.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["d/d"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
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
}, { name: "D/D/D Gust High King Alexander" });
