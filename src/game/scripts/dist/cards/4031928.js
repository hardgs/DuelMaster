// GENERATED from 4031928.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(4031928, (c) => {
  c.activate({
    speed: 1,
    description: "Target 1 monster your opponent controls; take control until the End Phase (approximated: cannot attack or change position).",
    condition: (g) => {
      return (len(g.monsters(g.opponentOf(g.player))) > 0);
    },
    operation: async (g) => {
      let pool = g.monsters(g.opponentOf(g.player));
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Take control of 1 monster",
      });
      if (T(truthy(len(ts)))) {
        g.addProp(ts[0], "cannot_attack", {
          duration: "end_turn",
        });
        g.addProp(ts[0], "cannot_change_position", {
          duration: "end_turn",
        });
        g.log("Control change approximated.");
      }
    },
  });
}, { name: "Change of Heart" });
