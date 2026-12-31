// GENERATED from 44223284.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(44223284, (c) => {
  c.continuous({
    range: ["monster"],
    description: "if this card would be destroyed by an effect that does not target it, it is not destroyed.",
    props: ["indestructible_effect"],
  });
}, { name: "Abyssal Kingshark" });
