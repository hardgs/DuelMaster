// GENERATED from 62015408.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(62015408, (c) => {
  c.quick({
    range: ["hand"],
    description: "If your opponent controls more monsters than you do (Quick Effect): You can discard this card; reveal 1 card in your Extra Deck, then look at your opponent's Extra Deck, also banish all cards in their Extra Deck with the same name as that revealed card. You can only use this effect of \"Ghost Reaper & Winter Cherries\" once per turn.",
    condition: (g) => {
      return ((len(g.extraDeck(g.opponentOf(g.player))) > 0) && (len(g.extraDeck(g.player)) > 0));
    },
    cost: (g) => {
      g.sendToGrave(g.card, {
        reason: "cost",
      });
    },
    operation: async (g) => {
      let ex = g.extraDeck(g.player);
      let ts = await g.selectCards({
        from: ex,
        min: 1,
        max: 1,
        title: "Reveal 1 card in your Extra Deck",
      });
      if (!(T(truthy(len(ts))))) {
        return;
      }
      g.reveal(ts);
      let dup = g.extraDeck(g.opponentOf(g.player)).filter((h) => {
        return (h.id === ts[0].id);
      });
      if (T(truthy(len(dup)))) {
        g.banish(dup, {
          faceDown: false,
        });
        g.log(("Banished all copies of " + ts[0].name + " from the opponent's Extra Deck."));
      }
    },
  });
}, { name: "Ghost Reaper & Winter Cherries" });
