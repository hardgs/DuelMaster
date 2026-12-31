// GENERATED from 34813545.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(34813545, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Activate 1 of these effects; ● Special Summon 1 \"Naturia\" monster from your hand or GY.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Immediately after this effect resolves, Synchro Summon 1 Synchro Monster, using ", "Fusion Summon 1 Fusion Monster from your Extra Deck, using monsters you control "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "extraSummon",
          kind: "synchro",
          sel: {
            t: "search",
            who: "me",
            where: "extra",
            filter: {
              kind: "monster",
              isSynchro: true,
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
      if ((opt === 2)) {
        await kit_op(g, {
          op: "extraSummon",
          kind: "fusion",
          sel: {
            t: "search",
            who: "me",
            where: "extra",
            filter: {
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
}, { name: "Naturia Blessing" });
