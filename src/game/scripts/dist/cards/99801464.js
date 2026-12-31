// GENERATED from 99801464.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(99801464, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can target 1 face-up monster on the field; equip this card from your hand or field to it.",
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
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "It gains 100 ATK/DEF.",
    stat: {
      atk: 100,
      def: 100,
    },
  });
}, { name: "Sari of the Silverwing Axe" });
