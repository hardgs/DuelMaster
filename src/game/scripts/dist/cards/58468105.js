// GENERATED from 58468105.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(58468105, (c) => {
  c.quick({
    range: ["monster"],
    speed: 3,
    description: "When your opponent activates a card or effect that targets this card on the field (Quick Effect): You can banish 1 \"Frightfur\" monster from your Extra Deck; negate that effect.",
    condition: (g) => {
      return ((g.chainLink != null) && (g.chainLink.player !== g.player));
    },
    operation: (g) => {
    },
  });
}, { name: "Dangerous Frightfur Nightmary" });
