// GENERATED from 80476891.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80476891, (c) => {
  c.ignition({
    range: ["monster"],
    description: "While this card is a Normal Monster on the field, you can Normal Summon it to have it become an Effect Monster with these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["When another Gemini monster is Normal Summoned: You can make that monster gain 5", "If a Gemini monster(s) you control would be destroyed by a card effect, you can "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: 500,
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              excludeSelf: true,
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
}, { name: "Poly-Chemicritter Hydragon" });
