// GENERATED from 73729209.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(73729209, (c) => {
  c.activate({
    speed: 2,
    description: "Target 1 face-up monster you control: it gains 400 ATK until the end of this turn.",
    condition: (g) => {
      return (len(g.monsters(g.player).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      })) > 0);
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
          atk: 400,
        }, {
          duration: "end_turn",
        });
      }
    },
  });
  c.ignition({
    range: ["grave"],
    description: "Banish this card from your GY: 1 monster you control gains 400 ATK until the end of this turn.",
    condition: (g) => {
      return (len(g.monsters(g.player).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      })) > 0);
    },
    limit: {
      count: 1,
      per: "duel",
    },
    cost: (g) => {
      g.banish(g.card, {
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
          atk: 400,
        }, {
          duration: "end_turn",
        });
      }
    },
  });
}, { name: "Skill Successor" });
