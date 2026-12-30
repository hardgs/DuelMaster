// GENERATED from 56713174.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(56713174, (c) => {
  c.ignition({
    range: ["hand"],
    description: "Discard this card: add up to 1 \"thunder dragondark\" from your Deck to your hand.",
    condition: (g) => {
      return g.deck(g.player).some((h) => {
        let $0;
        return (T($0 = h.name.toLowerCase().includes("thunder dragondark")) ? (h.uid !== g.card.uid) : $0);
      });
    },
    cost: (g) => {
      g.discard(g.card, {
        reason: "cost",
      });
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        return h.name.toLowerCase().includes("thunder dragondark");
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add up to 1 \"thunder dragondark\" to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "Thunder Dragondark" });
