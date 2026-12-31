// GENERATED from 43711255.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(43711255, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Activate by declaring 1 card name. Cards with that name, and their effects, cannot be used. Cards already on the field are not affected (including face-down cards).",
    operation: (g) => {
    },
  });
}, { name: "Prohibition" });
