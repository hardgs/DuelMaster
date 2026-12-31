// GENERATED from 51250293.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(51250293, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When you activate this card, you can also Tribute 1 WIND Spellcaster monster; Special Summon 1 \"Majespecter\" monster from your hand or GY, or if you Tributed a monster at activation, you can Special Summon 1 \"Majespecter\" monster from your Deck instead.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          race: "Spellcaster",
          attribute: "WIND",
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
          t: "search",
          who: "me",
          where: ["grave", "hand"],
          filter: {
            names: ["majespecter"],
            kind: "monster",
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
}, { name: "Majespecter Wind" });
