// GENERATED from 51831560.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51831560, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Gem-Knight\" card from your Deck to your hand, except \"Gem-Knight Nepyrim\", also any effect damage your opponent takes during the Main Phase this turn is halved.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["gem-knight"],
            exclude: "gem-knight nepyrim",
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
  c.ignition({
    range: ["monster"],
    description: "You can send 1 card from your hand to the GY, and if you do, Special Summon this card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Gem-Knight Nepyrim" });
