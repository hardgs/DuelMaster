// GENERATED from 54913680.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54913680, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Tribute 2 face-up \"Six Samurai\" monsters. Special Summon 1 \"Great Shogun Shien\" from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["six samurai"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 2,
          },
        },
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["great shogun shien"],
            kind: "monster",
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
}, { name: "Six Scrolls of the Samurai" });
