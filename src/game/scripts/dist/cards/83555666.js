// GENERATED from 83555666.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(83555666, (c) => {
  c.activate({
    speed: 2,
    description: "Target 1 face-up opponent monster: destroy it and inflict damage equal to its ATK to both players (approximation).",
    condition: (g) => {
      return (len(g.monsters(g.opponentOf(g.player)).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      })) > 0);
    },
    operation: async (g) => {
      let $0, $1;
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
        title: "Target 1 monster",
      });
      if (!(T(truthy(len(ts))))) {
        return;
      }
      let atk = tonum((T($1 = (T($0 = truthy(ts[0].baseAtk)) ? ts[0].baseAtk : $0)) ? $1 : 0));
      g.destroy(ts[0]);
      g.damage(g.opponentOf(g.player), atk);
      g.damage(g.player, atk);
    },
  });
}, { name: "Ring of Destruction" });
