// GENERATED from 3492538.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(3492538, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Insect Armor with Laser Cannon",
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
          race: "Insect",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Equip only to an Insect monster. It gains 700 ATK.",
    stat: {
      atk: 700,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "Insect Armor with Laser Cannon" });
