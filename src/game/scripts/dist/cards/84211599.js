// GENERATED from 84211599.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, aconcat, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(84211599, (c) => {
  c.activate({
    description: "Banish 6 cards from your Extra Deck, face-down; excavate the top 6 cards of your Deck, add 1 to your hand, shuffle the rest back.",
    condition: (g) => {
      return ((len(g.extraDeck(g.player)) >= 6) && (g.deckCount(g.player) >= 6));
    },
    operation: async (g) => {
      let ex = aconcat(g.extraDeck(g.player));
      let take = [];
      let i = 0;
      while (T(truthy(((i < 6) && len(ex))))) {
        take.push(ex.splice(g.random(len(ex)), 1)[0]);
        i = (i + 1);
      }
      g.banish(take, {
        faceDown: true,
      });
      let top = g.deckTop(g.player, 6);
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
}, { name: "Pot of Prosperity" });
