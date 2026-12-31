// GENERATED from 10691144.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(10691144, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "During this turn, each time a card(s) is removed from play from your hand, your side of the field, and/or your Graveyard by the effect of an opponent's Effect Monster: ● If a card in your hand is removed from play, remove from play up to 2 random cards in your opponent's hand. ● If a card you contro",
    operation: (g) => {
    },
  });
}, { name: "Mirror of the Ice Barrier" });
