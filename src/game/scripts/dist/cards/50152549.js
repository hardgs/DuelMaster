// GENERATED from 50152549.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(50152549, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Paralyzing Potion",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "A non Machine-Type monster equipped with this card cannot attack.",
    props: ["cannot_attack"],
  });
}, { name: "Paralyzing Potion" });
