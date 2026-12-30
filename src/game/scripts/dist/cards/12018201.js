// GENERATED from 12018201.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(12018201, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can destroy that monster",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
        kind: "monster",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon up to 3 non-Synchro FIRE monsters with 200 DEF from your GY in Defense Position, but negate their effects.",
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
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            pos: "defense",
            attribute: "FIRE",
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
}, { name: "Lavalval Exlord" });
