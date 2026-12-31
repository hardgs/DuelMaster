// GENERATED from 35877582.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(35877582, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While this card is an Equip Card, the equipped monster gains 1000 ATK/DEF.",
    stat: {
      atk: 1000,
      def: 1000,
    },
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Main Phase (Quick Effect): You can target 1 other face-up monster on the field; equip this card you control to it.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
          faceUp: true,
          excludeSelf: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Aiwass, the Magistus Spell Spirit" });
