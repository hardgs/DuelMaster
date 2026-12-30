// GENERATED from 24317029.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(24317029, (c) => {
  c.trigger({
    event: "flipped",
    description: "FLIP: Special Summon 1 matching monster from your Deck.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        let $0, $1, $2, $3;
        return (T($3 = (T($0 = h.isMonster()) ? h.name.toLowerCase().includes("gravekeeper's") : $0)) ? (tonum((T($2 = (T($1 = truthy(h.baseAtk)) ? h.baseAtk : $1)) ? $2 : 0)) <= 1500) : $3);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Special Summon 1 monster from your Deck",
      });
      if (T(truthy(len(ts)))) {
        g.specialSummon(ts[0]);
      }
    },
  });
}, { name: "Gravekeeper's Spy" });
