// GENERATED from 50584941.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay, kit_target } from '../kit.js';

export default defineCard(50584941, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Banish 1 \"Red Dragon Archfiend\" Synchro Monster from your Graveyard, then target 1 \"Red Dragon Archfiend\" Synchro Monster you control; its name becomes the banished monster's original name, and replace its effects with the banished monster's original effects.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          names: ["red dragon archfiend"],
          race: "Dragon",
          kind: "monster",
          isSynchro: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["red dragon archfiend"],
          race: "Dragon",
          kind: "monster",
          isSynchro: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Red Supremacy" });
