// GENERATED from 55410871.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(55410871, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Your opponent cannot target this card with card effects, also it cannot be destroyed by your opponent's card effects.",
    props: ["cannot_be_targeted"],
  });
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster, inflict double piercing battle damage.",
    props: ["piercing"],
  });
}, { name: "Blue-Eyes Chaos MAX Dragon" });
