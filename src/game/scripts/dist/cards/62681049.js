// GENERATED from 62681049.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(62681049, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate this card only if you control a Level 6 or higher \"Yosenju\" monster. While you have a \"Yosenju\" card in your Pendulum Zone, if a monster would be returned from the field to the hand by a card effect, shuffle it into the Deck instead, unless it is a \"Yosenju\" monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Dizzying Winds of Yosen Village" });
