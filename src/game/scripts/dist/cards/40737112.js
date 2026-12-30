// GENERATED from 40737112.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(40737112, (c) => {
  c.trigger({
    event: "turn_end",
    description: "End Phase (if Summoned this turn): add 1 Spell from your GY to your hand.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = truthy((T($0 = truthy(g.card)) ? g.card.onField : $0))) ? g.grave(g.player).some((h) => {
        return h.isSpell();
      }) : $1);
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let pool = g.grave(g.player).filter((h) => {
        return h.isSpell();
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 Spell from your GY to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
      }
    },
  });
}, { name: "Dark Magician of Chaos" });
