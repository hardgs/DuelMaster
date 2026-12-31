// GENERATED from 8561192.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(8561192, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Your opponent cannot target this card with card effects, except during your Main Phase 2.",
    props: ["cannot_be_targeted"],
  });
}, { name: "Leo, the Keeper of the Sacred Tree" });
