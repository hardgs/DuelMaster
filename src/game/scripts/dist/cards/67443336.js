// GENERATED from 67443336.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(67443336, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "activated",
    description: "If your opponent controls more cards than the combined number of cards in your hand and that you control: Draw cards equal to their surplus. You can only activate 1 \"Balance of Judgment\" per turn.",
    operation: (g) => {
    },
  });
}, { name: "Balance of Judgment" });
