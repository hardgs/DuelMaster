// GENERATED from 91554542.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(91554542, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While your opponent has 4 or less cards in their Graveyard, this card gains 600 ATK.",
    stat: {
      atk: 600,
    },
  });
  c.continuous({
    range: ["monster"],
    description: "While your opponent has 8 or more cards in their Graveyard, this card loses 300 ATK.",
    stat: {
      atk: -300,
    },
  });
}, { name: "Neo Flamvell Sabre" });
