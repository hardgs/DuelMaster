// GENERATED from 83764719.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(83764719, (c) => {
  const pool = (g) => {
    return g.cards({
      player: "both",
      location: "grave",
      kind: "monster",
    });
  };
  c.activate({
    description: "Target 1 monster in either Graveyard; Special Summon it.",
    condition: (g) => {
      return ((len(pool(g)) > 0) && (g.freeMonsterZones() > 0));
    },
    target: async (g) => {
      let t = await g.selectTargets({
        from: pool(g),
        title: "Select 1 monster from a Graveyard",
      });
      return (len(t) > 0);
    },
    operation: (g) => {
      let t = g.targets;
      if ((len(t) > 0)) {
        g.specialSummon(t[0]);
      }
    },
  });
}, { name: "Monster Reborn" });
