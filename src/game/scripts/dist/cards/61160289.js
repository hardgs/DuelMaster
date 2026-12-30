// GENERATED from 61160289.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(61160289, (c) => {
  c.ignition({
    range: ["grave"],
    description: "You can Tribute 2 monsters;",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfLocation",
        where: "grave",
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 2,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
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
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 LIGHT or DARK Reptile monster from your GY, except \"Amunessia, the Ogdoadic Queen\".",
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
            race: "Reptile",
            attribute: "LIGHT",
            names: ["amunessia, the ogdoadic queen"],
            exclude: "amunessia, the ogdoadic queen",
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
}, { name: "Amunessia, the Ogdoadic Queen" });
