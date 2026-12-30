// GENERATED from 81119816.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(81119816, (c) => {
  c.trigger({
    event: "sent_to_grave",
    range: ["grave"],
    description: "If sent to the GY as material: send 1 \"prank-kids\" card from your Deck to the GY.",
    condition: (g) => {
      let $0, $1, $2;
      return (T($2 = truthy((T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? (g.event.from === "monster") : $1))) ? g.deck(g.player).some((h) => {
        return h.name.toLowerCase().includes("prank-kids");
      }) : $2);
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        return h.name.toLowerCase().includes("prank-kids");
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Send 1 prank-kids card to GY",
      });
      if (T(truthy(len(ts)))) {
        g.sendToGrave(ts);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "Prank-Kids Fansies" });
