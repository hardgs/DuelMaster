// GENERATED from 34568783.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay, kit_target } from '../kit.js';

export default defineCard(34568783, (c) => {
  c.ignition({
    range: ["grave", "banished"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can banish 1 \"Genex\" monster from your GY; this card gains that monster's Attribute, then if you banished a Tuner to activate this effect, you can treat this card as a Tuner until the end of this turn.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          names: ["genex"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["grave", "banished"],
    description: "If you control a \"Genex\" Synchro Monster: You can target 2 \"Genex\" monsters in your GY, including this card; add them to your hand, also for the rest of this turn, any card sent to your GY is banished instead.",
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
          names: ["genex"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "R-Genex Undine" });
