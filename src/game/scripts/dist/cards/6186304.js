// GENERATED from 6186304.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6186304, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "When this card is activated: You can add 1 \"Destiny HERO - Plasma\" from your Deck or GY to your hand. While you control \"Destiny HERO - Plasma\", apply the following effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["You cannot draw during the Draw Phase.", "Your opponent cannot target cards you control with card effects.", "Each \"Destiny HERO - Plasma\" you control gains 100 ATK for each monster in the G"], "Choose an effect");
      if ((opt === 3)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "me",
            where: "field",
            filter: {
              names: ["destiny hero - plasma"],
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: 100,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "D - Force" });
