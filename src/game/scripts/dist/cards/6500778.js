// GENERATED from 6500778.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6500778, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "While this card is face-up on the field, any card sent to your GY is banished instead. You can activate 1 of these effects; ● Add 1 \"Macro Cosmos\", or 1 card that mentions it, from your Deck to your hand, except \"Chaos Distill\".",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["If \"Macro Cosmos\" is on the field: Banish this face-up card from the Spell & Tra"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "both",
            where: "spelltrap",
            filter: {
              kind: "spelltrap",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              attribute: "LIGHT",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "Chaos Distill" });
