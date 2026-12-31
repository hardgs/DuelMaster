// GENERATED from 63181559.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63181559, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects; ● Fusion Summon 1 \"Trickstar\" Fusion Monster from your Extra Deck, by banishing its materials from your GY.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Immediately after this effect resolves, Link Summon 1 \"Trickstar\" Link Monster. "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "extraSummon",
          kind: "link",
          sel: {
            t: "search",
            who: "me",
            where: "extra",
            filter: {
              names: ["trickstar"],
              kind: "monster",
              isLink: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          mats: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              kind: "monster",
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
}, { name: "Trickstar Diffusion" });
