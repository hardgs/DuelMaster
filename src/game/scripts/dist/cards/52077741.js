// GENERATED from 52077741.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(52077741, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle with a monster that has 1900 or more ATK.",
    props: ["indestructible_battle"],
  });
}, { name: "Obnoxious Celtic Guard" });
