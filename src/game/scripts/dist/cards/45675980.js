// GENERATED from 45675980.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45675980, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "you can: Immediately after this effect resolves, Synchro Summon 1 Synchro Monster, using monsters you control as material, including a Dragon monster. While you control a \"Bystial\" monster, banish any monsters that would be sent to your opponent's GY as Tributes for their Ritual Summon, or as materi",
    operation: async (g) => {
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
    },
  });
}, { name: "Etude of the Branded" });
