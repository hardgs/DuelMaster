// GENERATED from 36472900.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(36472900, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle with a monster that has 1900 or more ATK.",
    props: ["indestructible_battle"],
  });
}, { name: "Sonic Chick" });
