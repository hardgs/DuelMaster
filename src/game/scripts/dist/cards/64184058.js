// GENERATED from 64184058.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(64184058, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"HERO\" monster from your GY to your hand during the End Phase of this turn.",
    limit: {
      count: 1,
      per: "duel",
      scope: "name",
      group: "shared",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            names: ["hero"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "Return this card to your hand, and if you do, make that effect damage to you 0.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Destiny HERO - Decider" });
