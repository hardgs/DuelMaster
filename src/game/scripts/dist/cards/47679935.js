// GENERATED from 47679935.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(47679935, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is activated: You can add 1 \"Aleister the Invoker\" from your Deck to your hand. The activation of your cards and effects that include an effect that Fusion Summons a Fusion Monster cannot be negated, also your opponent's cards and effects cannot activate when a monster is Fusion Summo",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["aleister the invoker"],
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
}, { name: "Magical Meltdown" });
