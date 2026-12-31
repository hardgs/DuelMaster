// GENERATED from 4160316.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay, kit_target } from '../kit.js';

export default defineCard(4160316, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Place 1 \"Centur-Ion\" monster from your hand or GY in your Spell & Trap Zone as a face-up Continuous Trap. If a \"Centur-Ion\" Synchro Monster(s) is Special Summoned to your field, while this card is in your GY (except during the Damage Step): You can banish this card, then target 1 \"Centur-Ion\" monste",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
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
        where: "grave",
        who: "me",
        filter: {
          names: ["centur-ion"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Centur-Ion Bonds" });
