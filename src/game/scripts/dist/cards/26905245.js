// GENERATED from 26905245.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(26905245, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Metal Reflect Slime",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Special Summon this card in Defense Position as an Effect Monster (Aqua/WATER/Level 10/ATK 0/DEF 3000). (This card is also still a Trap.) This card cannot attack.",
    props: ["cannot_attack"],
  });
}, { name: "Metal Reflect Slime" });
