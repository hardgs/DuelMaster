// GENERATED from 83831356.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(83831356, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Runaway Karakuri",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Select 1 face-up \"Karakuri\" monster on the field. Until the End Phase, it gains 1000 ATK but its effect(s) is negated.",
    stat: {
      atk: 1000,
    },
  });
}, { name: "Runaway Karakuri" });
