// GENERATED from 25964547.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(25964547, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Choose 1 \"Dream Mirror of Joy\" and 1 \"Dream Mirror of Terror\" from your hand and/or Deck, and place 1 in your Field Zone and the other in your opponent's Field Zone, face-up.",
    operation: (g) => {
    },
  });
}, { name: "Dream Mirror Hypnagogia" });
