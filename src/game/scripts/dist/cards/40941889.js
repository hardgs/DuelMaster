// GENERATED from 40941889.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(40941889, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can target 1 \"Utopia\" monster you control; equip this monster from your hand or your side of the field to that target.",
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
          names: ["utopia"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "It gains 1000 ATK.",
    stat: {
      atk: 1000,
    },
  });
}, { name: "ZW - Asura Strike" });
