// GENERATED from 99861526.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(99861526, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card can attack your opponent directly, but when it does so using this effect, the battle damage inflicted to your opponent is the original ATK of this card.",
    props: ["direct_attack"],
  });
}, { name: "Submarineroid" });
