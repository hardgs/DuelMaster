// GENERATED from 69087397.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69087397, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Banish 1 Winged Beast monster from your hand or face-up field; add 1 \"Floowandereeze\" monster or \"Floowandereeze\" Field Spell from your Deck to your hand, then gain 500 LP.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["floowandereeze"],
            kind: "spell",
            isFieldSpell: true,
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
}, { name: "Floowandereeze and the Advent of Adventure" });
