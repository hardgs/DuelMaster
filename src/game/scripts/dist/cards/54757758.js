// GENERATED from 54757758.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(54757758, (c) => {
  c.continuous({
    range: ["monster"],
    description: "2 monsters with the same Attribute but different Types\nYour opponent cannot target this card, or monsters on the field with the same Attribute as this card, with card effects.",
    props: ["cannot_be_targeted"],
  });
}, { name: "Mudragon of the Swamp" });
