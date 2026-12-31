// GENERATED from 23270035.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(23270035, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Reveal 1 Normal Monster from your Deck, and 1 Effect Monster from your Deck with the same Type, Attribute, and Level, then your opponent randomly chooses 1 for you to add to your hand, also you shuffle the other into your Deck. You can only activate 1 \"Monster Assortment\" per turn.",
    operation: (g) => {
    },
  });
}, { name: "Monster Assortment" });
