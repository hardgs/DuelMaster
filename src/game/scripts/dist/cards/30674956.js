// GENERATED from 30674956.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(30674956, (c) => {
  c.ignition({
    description: "Target 1 WIND monster in your opponent's GY: Special Summon it to your field.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && g.grave(g.opponentOf(g.player)).some((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.attribute)) ? h.attribute : $0)) ? $1 : "")).toLowerCase() === "wind") : $2);
      }));
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let pool = g.grave(g.opponentOf(g.player)).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.attribute)) ? h.attribute : $0)) ? $1 : "")).toLowerCase() === "wind") : $2);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Special Summon 1 WIND monster",
      });
      if (T(truthy(len(ts)))) {
        g.specialSummon(ts[0], {
          player: g.player,
        });
      }
    },
  });
  c.trigger({
    event: "destroyed",
    range: ["grave"],
    description: "If this Link Summoned card is destroyed by battle or by an opponent card effect: add 1 WIND monster from your Deck to your hand.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? g.deck(g.player).some((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.attribute)) ? h.attribute : $0)) ? $1 : "")).toLowerCase() === "wind") : $2);
      }) : $1);
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.attribute)) ? h.attribute : $0)) ? $1 : "")).toLowerCase() === "wind") : $2);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 WIND monster to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "Wynn the Wind Charmer, Verdant" });
