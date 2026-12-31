// GENERATED from 44800181.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(44800181, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If a Chain (of 2 or more Links) occurred in your Main Phase 1, this card can attack twice during the Battle Phase this turn.",
    props: ["attack_twice"],
  });
}, { name: "Combo Master" });
