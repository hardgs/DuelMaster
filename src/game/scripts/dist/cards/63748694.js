// GENERATED from 63748694.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63748694, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can reveal 1 other \"Gunkan Suship Shari\" in your hand; Special Summon this card from your hand, then you can apply this effect.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 1 \"Gunkan\" monster from your Deck, except \"Gunkan Suship Shari\", "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["gunkan"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["extra", "deck"],
            filter: {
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
    },
  });
}, { name: "Gunkan Suship Shari Red" });
