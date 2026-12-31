// GENERATED from 76334960.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76334960, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you have an \"Aleister\" monster in your field, GY, or banishment: Activate 1 of these effects; ● Fusion Summon 1 \"Invoked\" Fusion Monster from your Extra Deck, by banishing 1 monster in your hand or field and 1 monster in your Deck as material.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Fusion Summon 1 \"Invoked\" Fusion Monster from your Extra Deck, by banishing 1 mo"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "extraSummon",
          kind: "fusion",
          sel: {
            t: "search",
            who: "me",
            where: "extra",
            filter: {
              names: ["invoked"],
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
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Invocation - \"Grail\"" });
