// GENERATED from 50939127.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(50939127, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card cannot be destroyed by battle with a monster that has 1900 or less ATK.",
    props: ["indestructible_battle"],
  });
}, { name: "Different Dimension Dragon" });
