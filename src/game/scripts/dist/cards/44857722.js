// GENERATED from 44857722.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(44857722, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Each time a monster(s) is destroyed by battle or effect, place 1 Full Moon Counter on this card for each. You can remove Full Moon Counters from this card, then activate 1 of these effects; ● 1: Special Summon 1 Level 6 or lower monster (Fiend or Fairy) from your hand or GY.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["3: Add 1 Level 10 DARK monster from your Deck to your hand.", "5: Special Summon 1 Level 10 monster from your hand or GY."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              attribute: "DARK",
              kind: "monster",
              level: 10,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["grave", "hand"],
            filter: {
              kind: "monster",
              level: 10,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Full Moon Mirror" });
