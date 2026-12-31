// GENERATED from 49375719.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(49375719, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If the ATK of each monster your opponent controls is higher than the ATK of this card, this card can attack your opponent directly.",
    props: ["direct_attack"],
  });
}, { name: "Cyber Tutu" });
