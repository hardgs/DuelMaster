// GENERATED from 99311889.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(99311889, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Show 1 \"Nerva the Power Patron of Creation\", 1 \"Jupiter the Power Patron of Destruction\", and 1 \"Junora the Power Patron of Tuning\" from your Extra Deck, face-up Monster Zone, and/or GY, and if you do, your opponent cannot activate cards or effects in response to the activation of your \"Power Patron",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["power patron"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Prohibitive Power Patron Purview - Vilaea" });
