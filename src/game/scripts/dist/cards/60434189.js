// GENERATED from 60434189.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(60434189, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "This turn, cards in Pendulum Zones cannot be destroyed by your opponent's card effects, also negate any effect activated by your opponent that targeted a card(s) in the Pendulum Zones.",
    operation: (g) => {
    },
  });
}, { name: "Pendulum Impenetrable" });
