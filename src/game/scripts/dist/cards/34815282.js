// GENERATED from 34815282.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(34815282, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Miniaturize",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Activate this card by targeting 1 face-up monster on the field with more than 1000 original ATK that has a Level; its Level is reduced by 1, also it loses 1000 ATK. When that monster leaves the field, destroy this card.",
    stat: {
      atk: -1000,
    },
  });
}, { name: "Miniaturize" });
