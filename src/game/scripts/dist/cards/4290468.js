// GENERATED from 4290468.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(4290468, (c) => {
  c.ignition({
    description: "Banish 1 Plant monster from your GY: halve 1 face-up opponent monster's ATK (end of turn).",
    condition: (g) => {
      let $0;
      return (T($0 = g.grave(g.player).some((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "plant") : $2);
      })) ? (len(g.monsters(g.opponentOf(g.player)).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      })) > 0) : $0);
    },
    limit: {
      count: 1,
    },
    cost: (g) => {
      let pool = g.grave(g.player).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "plant") : $2);
      });
      if (!(T(truthy(len(pool))))) {
        return false;
      }
      g.banish(pool[0], {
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
        title: "Halve 1 monster's ATK",
      });
      if (T(truthy(len(ts)))) {
        g.modifyStat(ts[0], {
          atk: (-Math.floor((ts[0].atk / 2))),
        }, {
          duration: "end_turn",
        });
      }
    },
  });
}, { name: "Splendid Rose" });
