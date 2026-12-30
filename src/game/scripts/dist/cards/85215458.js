// GENERATED from 85215458.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(85215458, (c) => {
  c.quick({
    range: ["hand"],
    description: "Send this card from your hand to the GY: 1 matching monster you control gains 1400 ATK until the end of this turn.",
    condition: (g) => {
      return (len(g.monsters(g.player)) > 0);
    },
    cost: (g) => {
      g.sendToGrave(g.card, {
        reason: "cost",
      });
    },
    operation: async (g) => {
      let pool = g.monsters(g.player).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Boost 1 monster",
      });
      if (T(truthy(len(ts)))) {
        g.modifyStat(ts[0], {
          atk: 1400,
        }, {
          duration: "end_turn",
        });
      }
    },
  });
}, { name: "Blackwing - Kalut the Moon Shadow" });
