// GENERATED from 64187086.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay, kit_target } from '../kit.js';

export default defineCard(64187086, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Discard 1 card, then target 1 \"Earthbound Immortal\" monster and 1 Field Spell in your GY; add those targets to your hand.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: [],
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
          names: ["earthbound immortal"],
          kind: "spell",
          isFieldSpell: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Earthbound Immortal Revival" });
