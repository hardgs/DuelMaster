// GENERATED from 2980764.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(2980764, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card cannot be destroyed by battle with a DARK monster, also you take no battle damage from that battle.",
    props: ["indestructible_battle"],
  });
}, { name: "Consecrated Light" });
