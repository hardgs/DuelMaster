// GENERATED from 58293343.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(58293343, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can target 1 face-up monster you control; equip this monster to that target.",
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
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "It gains 400 ATK/DEF, also it can make 3 attacks during each Battle Phase.",
    stat: {
      atk: 400,
      def: 400,
    },
  });
}, { name: "Tyrant Burst Dragon" });
