// GENERATED from 54351224.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(54351224, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Ritual Weapon",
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
          levelMax: 6,
          isRitual: true,
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Equip only to a Level 6 or lower Ritual Monster. It gains 1500 ATK and DEF.",
    stat: {
      atk: 1500,
      def: 1500,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "Ritual Weapon" });
