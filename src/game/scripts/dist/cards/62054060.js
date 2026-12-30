// GENERATED from 62054060.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(62054060, (c) => {
  c.continuous({
    range: ["monster", "spell", "field"],
    props: ["lock_trap"],
    description: "your opponent cannot activate Trap Cards during the next turn.",
  });
}, { name: "Sage of Stillness" });
