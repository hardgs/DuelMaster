// GENERATED from 99050989.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(99050989, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If the only cards your opponent controls are face-up monsters with 1600 or more ATK, this card can attack your opponent directly.",
    props: ["direct_attack"],
  });
}, { name: "Drillago" });
