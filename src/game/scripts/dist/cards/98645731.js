// GENERATED from 98645731.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(98645731, (c) => {
  c.activate({
    description: "Excavate the top 3 cards of your Deck, add 1 of them to your hand, shuffle the rest back.",
    condition: (g) => {
      return (g.deckCount(g.player) >= 3);
    },
    operation: async (g) => {
      let top = g.deckTop(g.player, 3);
      g.reveal(top);
      let ts = await g.selectCards({
        from: top,
        min: 1,
        max: 1,
        title: "Add 1 excavated card to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
      }
      g.toDeck(top, {
        position: "shuffle",
      });
    },
  });
}, { name: "Pot of Duality" });
