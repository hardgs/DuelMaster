// GENERATED from 7093411.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, aconcat, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(7093411, (c) => {
  c.trigger({
    event: "summoned",
    description: "When this card is Summoned: place 1 \"crystal beast\" monster in your Spell & Trap Zone (approximated: add it to your hand).",
    condition: (g) => {
      let $0, $1;
      return (T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? aconcat(g.hand(g.player), g.deck(g.player), g.grave(g.player)).some((h) => {
        return h.name.toLowerCase().includes("crystal beast");
      }) : $1);
    },
    operation: async (g) => {
      let pool = aconcat(g.hand(g.player), g.deck(g.player), g.grave(g.player)).filter((h) => {
        return h.name.toLowerCase().includes("crystal beast");
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Place 1 crystal beast monster",
      });
      if (!(T(truthy(len(ts))))) {
        return;
      }
      if ((ts[0].location === "deck")) {
        g.shuffle(g.player);
      }
      if ((ts[0].location !== "hand")) {
        g.toHand(ts[0]);
      }
    },
  });
}, { name: "Crystal Beast Sapphire Pegasus" });
