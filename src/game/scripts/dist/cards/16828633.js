// GENERATED from 16828633.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(16828633, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "Once per turn, if you control another \"Genex\" monster, you can make this card's name \"Genex Controller\" until the End Phase.",
    operation: (g) => {
    },
  });
}, { name: "Genex Spare" });
