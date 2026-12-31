// GENERATED from 22512237.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(22512237, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While you have no cards in your hand, your opponent cannot activate Spell Cards.",
    props: ["lock_spell"],
  });
}, { name: "Mechanical Hound" });
