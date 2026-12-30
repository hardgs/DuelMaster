// GENERATED from 87910978.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(87910978, (c) => {
  c.activate({
    description: "Pay 800 LP, then Target 1 face-up monster your opponent controls; take control of it until the End Phase (approximated: it cannot attack or change position while controlled).",
    condition: (g) => {
      return ((g.lp(g.player) > 800) && (len(g.monsters(g.opponentOf(g.player)).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      })) > 0));
    },
    cost: (g) => {
      g.damage(g.player, 800, {
        reason: "cost",
      });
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
        title: "Take control of 1 monster",
      });
      if (!(T(truthy(len(ts))))) {
        return;
      }
      g.addProp(ts[0], "cannot_attack", {
        duration: "end_turn",
      });
      g.addProp(ts[0], "cannot_change_position", {
        duration: "end_turn",
      });
      g.log("Control change approximated: the monster cannot attack or change position this turn.");
    },
  });
}, { name: "Brain Control" });
