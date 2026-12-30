// GENERATED from 26669055.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(26669055, (c) => {
  c.continuous({
    range: ["monster", "spell", "field"],
    props: ["lock_spell"],
    description: "your opponent cannot activate Spell Cards during the next turn.",
  });
}, { name: "Sage of Silence" });
