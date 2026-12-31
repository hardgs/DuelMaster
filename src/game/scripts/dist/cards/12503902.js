// GENERATED from 12503902.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(12503902, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Rare Metalmorph",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Activate this card by targeting 1 Machine-Type monster on the field; it gains 500 ATK. Once, negate a Spell effect that targets that monster. When that monster leaves the field, destroy this card.",
    stat: {
      atk: 500,
    },
  });
}, { name: "Rare Metalmorph" });
