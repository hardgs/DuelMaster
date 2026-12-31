// GENERATED from 99267150.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(99267150, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle with a DARK, EARTH, WATER, FIRE, or WIND monster.",
    props: ["indestructible_battle"],
  });
}, { name: "Five-Headed Dragon" });
