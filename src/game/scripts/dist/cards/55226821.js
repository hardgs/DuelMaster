// GENERATED from 55226821.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_target } from '../kit.js';

export default defineCard(55226821, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Lightning Blade",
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
          race: "Warrior",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Equip only to a Warrior-Type monster. It gains 800 ATK. All WATER monsters lose 500 ATK.",
    stat: {
      atk: -500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Warrior",
        attribute: "WATER",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Lightning Blade" });
