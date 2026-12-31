// GENERATED from 42015635.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(42015635, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Neo Space",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "\"Elemental HERO Neos\" and all Fusion Monsters that specifically list \"Elemental HERO Neos\" as a Fusion Material gain 500 ATK. Fusion Monsters that specifically list \"Elemental HERO Neos\" as a Fusion Material do not have to activate their effects during the End Phase that shuffle them into the Extra ",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["elemental hero neos"],
        kind: "monster",
        isFusion: true,
      }, t, g);
    },
  });
}, { name: "Neo Space" });
