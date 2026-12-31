// GENERATED from 29369059.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29369059, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects (but you can only use each effect of \"Yummy☆Surprise\" once per turn); ● Target 2 LIGHT Beast monsters you control and 2 cards your opponent controls; return them to the hand.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 1 \"Yummy\" monster from your hand or GY, but it cannot attack dire", "Return 1 Field Spell from your face-up field or GY to the hand, then you can pla"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["grave", "hand"],
            filter: {
              names: ["yummy"],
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
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toHand",
          sel: {
            t: "cards",
            who: "me",
            where: "grave",
            filter: {
              kind: "spell",
              isFieldSpell: true,
              faceUp: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Yummy☆Surprise" });
