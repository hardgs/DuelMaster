// GENERATED from 93717133.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(93717133, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by Tributing 2 monsters with 2000 or more ATK. During the Battle Step, if this card battles an opponent's monster (Quick Effect): You can target that opponent's monster; banish both this card from the field and that target. Return those banished monsters to the field at the end of the Battle Phase, and if you banished an Xyz Monster, this card gains 500 ATK for each material it had when it was banished.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && (len(g.monsters(g.player).filter((h) => {
        return (!(T(truthy(h.raw.faceDown))) && (h.atk >= 2000));
      })) >= 2));
    },
    cost: async (g) => {
      let $0;
      let pool = g.monsters(g.player).filter((h) => {
        return (!(T(truthy(h.raw.faceDown))) && (h.atk >= 2000));
      });
      if ((len(pool) < 2)) {
        return false;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 2,
        max: 2,
        title: "Tribute 2 monster(s)",
      });
      if ((len(ts) < 2)) {
        return false;
      }
      $0 = ts;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const t = $0[$i3];
        g.sendToGrave(t, {
          reason: "tribute",
        });
      }
    },
    operation: (g) => {
      g.specialSummon(g.card);
    },
  });
}, { name: "Galaxy-Eyes Photon Dragon" });
