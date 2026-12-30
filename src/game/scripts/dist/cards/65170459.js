// GENERATED from 65170459.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(65170459, (c) => {
  const isFaceUpMonster = (g, t) => {
    return g.monsters("both").some((h) => {
      return (h.uid === t.uid);
    });
  };
  let delta = (g, t) => {
    let $0, $1, $2;
    return (T($2 = ((tostr((T($1 = (T($0 = truthy(t.attribute)) ? t.attribute : $0)) ? $1 : "")).toLowerCase() === "water") && 500)) ? $2 : -400);
  };
  c.continuous({
    stat: {
      atk: delta,
      def: delta,
    },
    appliesTo: (g, t) => {
      let $0, $1, $2;
      return (T($2 = truthy(isFaceUpMonster(g, t))) ? ["water", "fire"].includes(tostr((T($1 = (T($0 = truthy(t.attribute)) ? t.attribute : $0)) ? $1 : "")).toLowerCase()) : $2);
    },
    description: "All WATER monsters on the field gain 500 ATK and DEF, also all FIRE monsters on the field lose 400 ATK and DEF.",
  });
  c.trigger({
    event: "destroyed",
    range: ["grave"],
    description: "If this card is destroyed by battle or card effect: add 1 WATER monster from your GY to your hand.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? g.grave(g.player).some((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.attribute)) ? h.attribute : $0)) ? $1 : "")).toLowerCase() === "water") : $2);
      }) : $1);
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let pool = g.grave(g.player).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.attribute)) ? h.attribute : $0)) ? $1 : "")).toLowerCase() === "water") : $2);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 WATER monster to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
      }
    },
  });
}, { name: "Mistar Boy" });
