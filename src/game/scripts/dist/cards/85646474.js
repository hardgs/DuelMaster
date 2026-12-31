// GENERATED from 85646474.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85646474, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card you control is destroyed by battle with an opponent's attacking monster and sent to your Graveyard: You can Special Summon 1 \"Gravekeeper's\" monster from your Deck in face-down Defense Position, except \"Gravekeeper's Nobleman\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["gravekeeper's", "gravekeeper's nobleman"],
            kind: "monster",
            faceUp: false,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Gravekeeper's Nobleman" });
