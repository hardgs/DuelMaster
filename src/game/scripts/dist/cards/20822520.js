// GENERATED from 20822520.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20822520, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you have 5 or more \"Spellbook\" Spell Cards in your Graveyard: Excavate the top 2 cards of your Deck, add any excavated \"Spellbook\" Spell Cards to your hand, also shuffle the other cards into the Deck. You cannot activate any Spell Cards the turn you activate this card, except \"Spellbook\" Spell Ca",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Spellbook Library of the Heliosphere" });
