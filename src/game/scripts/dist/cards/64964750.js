// GENERATED from 64964750.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(64964750, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Declare 1 card name; for the rest of this turn, your opponent cannot activate cards, or the effects of cards, with the same original name as that declared card. The same restrictions apply to you, but for the rest of this Duel instead of just this turn. You can only activate 1 \"Sales Ban\" per turn.",
    operation: (g) => {
    },
  });
}, { name: "Sales Ban" });
