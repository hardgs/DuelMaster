// GENERATED from 40240595.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(40240595, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can target 1 \"Petit Moth\" you control; equip this card from your hand to that target.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          names: ["petit moth"],
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Cocoon of Evolution" });
