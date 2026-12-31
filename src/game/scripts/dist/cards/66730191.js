// GENERATED from 66730191.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66730191, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Apply 1 of these effects, or if you activated this card during the Battle Phase, you can apply any of them, in sequence.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Add 1 Level 4 or lower FIRE Dragon monster from your Deck to your hand.", "Special Summon 1 FIRE Dragon monster from your hand."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              race: "Dragon",
              attribute: "FIRE",
              kind: "monster",
              levelMax: 4,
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
            where: "hand",
            filter: {
              race: "Dragon",
              attribute: "FIRE",
              kind: "monster",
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
}, { name: "Sangen Kaimen" });
