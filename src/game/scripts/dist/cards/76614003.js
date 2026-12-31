// GENERATED from 76614003.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(76614003, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "sent_to_grave",
    description: "When this card you control is sent to the Graveyard, look at the top card of your Deck. Return that card to either the top or the bottom of the Deck.",
    operation: (g) => {
    },
  });
}, { name: "Dark Tinker" });
