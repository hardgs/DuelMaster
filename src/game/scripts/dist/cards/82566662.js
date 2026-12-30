// GENERATED from 82566662.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(82566662, (c) => {
  c.continuous({
    range: ["monster", "spell", "field"],
    props: ["lock_monster"],
    description: "Your opponent cannot activate monster effects during the Battle Phase.",
  });
}, { name: "Taotie Dragon" });
