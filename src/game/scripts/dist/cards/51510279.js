// GENERATED from 51510279.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(51510279, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can target 1 Normal Monster or 1 \"Magikey\" monster in your GY; add it to your hand, then you can apply 1 of these effects.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["magikey"],
          kind: "monster",
          isNormal: true,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Fusion Summon 1 \"Magikey\" Fusion Monster from your Extra Deck in Defense Positio", "Ritual Summon 1 \"Magikey\" Ritual Monster from your hand in Defense Position, by "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "extraSummon",
          kind: "fusion",
          sel: {
            t: "search",
            who: "me",
            where: "extra",
            filter: {
              names: ["magikey"],
              kind: "monster",
              isFusion: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          mats: {
            t: "cards",
            who: "me",
            where: ["hand", "monster"],
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "defense",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "extraSummon",
          kind: "ritual",
          sel: {
            t: "search",
            who: "me",
            where: "hand",
            filter: {
              names: ["magikey"],
              kind: "monster",
              isRitual: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          mats: {
            t: "cards",
            who: "me",
            where: ["hand", "monster"],
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "defense",
        });
      }
    },
  });
}, { name: "Magikey Duo" });
