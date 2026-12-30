// GENERATED from 25191307.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(25191307, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon them in Defense Position.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "me",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            faceUp: true,
            race: "Beast",
          },
          n: {
            min: 0,
            max: 0,
          },
        }, {
          t: "control",
          who: "me",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
          },
          n: {
            min: 0,
            max: 0,
          },
        }],
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 2,
          max: 2,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          names: ["raidraptor"],
          levelMax: 4,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "defense",
      });
    },
  });
}, { name: "Raidraptor - Bloom Vulture" });
