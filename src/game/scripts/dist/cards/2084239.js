// GENERATED from 2084239.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(2084239, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Wetlands",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All Aqua-Type/WATER/Level 2 or lower monsters gain 1200 ATK.",
    stat: {
      atk: 1200,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Aqua",
        attribute: "WATER",
        kind: "monster",
        levelMax: 2,
      }, t, g);
    },
  });
}, { name: "Wetlands" });
