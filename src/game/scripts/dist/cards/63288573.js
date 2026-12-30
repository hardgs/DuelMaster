// GENERATED from 63288573.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(63288573, (c) => {
  c.trigger({
    event: "special_summoned",
    description: "If this card is Special Summoned: add 1 \"sky striker\" Spell from your GY to your hand.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? g.grave(g.player).some((h) => {
        let $0;
        return (T($0 = h.isSpell()) ? h.name.toLowerCase().includes("sky striker") : $0);
      }) : $1);
    },
    operation: async (g) => {
      let pool = g.grave(g.player).filter((h) => {
        let $0;
        return (T($0 = h.isSpell()) ? h.name.toLowerCase().includes("sky striker") : $0);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 Spell from GY",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
      }
    },
  });
}, { name: "Sky Striker Ace - Kagari" });
