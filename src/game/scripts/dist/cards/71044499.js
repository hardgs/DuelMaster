// GENERATED from 71044499.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(71044499, (c) => {
  c.activate({
    speed: 1,
    description: "Target 1 face-down monster on the field; destroy it (and banish it, plus copies in both Decks).",
    condition: (g) => {
      return g.monsters("both").some((h) => {
        return h.raw.faceDown;
      });
    },
    operation: async (g) => {
      let $0;
      let pool = g.monsters("both").filter((h) => {
        return h.raw.faceDown;
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Destroy 1 face-down monster",
      });
      if (!(T(truthy(len(ts))))) {
        return;
      }
      g.destroy(ts[0]);
      g.banish(ts[0]);
      $0 = [g.player, g.opponentOf(g.player)];
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const p = $0[$i3];
        let same = g.deck(p).filter((h) => {
          return (h.id === ts[0].id);
        });
        if (T(truthy(len(same)))) {
          g.banish(same);
        }
      }
    },
  });
}, { name: "Nobleman of Crossout" });
