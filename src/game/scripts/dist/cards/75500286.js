// GENERATED from 75500286.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(75500286, (c) => {
  c.activate({
    description: "Banish 1 card from your Deck, face-up. During your second Standby Phase after activation: add it to your hand.",
    condition: (g) => {
      return (g.deckCount(g.player) > 0);
    },
    operation: async (g) => {
      let pool = g.deck(g.player);
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Banish 1 card from your Deck (face-up)",
      });
      if (!(T(truthy(len(ts))))) {
        return;
      }
      g.banish(ts[0]);
      g.setFlag(g.card, "sarcUid", ts[0].raw.instanceId);
      g.setFlag(g.card, "sarcTurn", g.turn);
      g.shuffle(g.player);
    },
  });
  c.trigger({
    event: "phase_start",
    range: ["field"],
    description: "During your 2nd Standby Phase: add the banished card to your hand.",
    condition: (g) => {
      let $0;
      return (T($0 = truthy((((g.event.phase === "standby") && (g.event.player === g.player)) && g.flag(g.card, "sarcUid")))) ? (g.turn >= ((() => {
        let v_1 = g.flag(g.card, "sarcTurn");
        if (T(truthy(v_1))) {
          return v_1;
        } else {
          return 0;
        }
      })() + 2)) : $0);
    },
    operation: (g) => {
      let c2 = g.find(g.flag(g.card, "sarcUid"));
      if (T(truthy(c2))) {
        g.toHand(c2);
        g.destroy(g.card);
      }
    },
  });
}, { name: "Gold Sarcophagus" });
