// GENERATED from 69946549.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(69946549, (c) => {
  c.quick({
    description: "Once per turn: target 1 face-up opponent monster; place a Predator Counter on it (its effects are negated while it has one - approximation).",
    condition: (g) => {
      return (len(g.monsters(g.opponentOf(g.player)).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      })) > 0);
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let pool = g.monsters(g.opponentOf(g.player)).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Place a Predator Counter",
      });
      if (T(truthy(len(ts)))) {
        g.addProp(ts[0], "negated_effects", {
          duration: "end_turn",
        });
      }
    },
  });
}, { name: "Predaplant Dragostapelia" });
