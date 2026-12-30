// GENERATED from 53183600.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(53183600, (c) => {
  c.ignition({
    range: ["hand"],
    description: "Cannot be Normal Summoned/Set. Must first be Special Summoned (from your hand) by Tributing 2 monsters, while you control \"Toon World\". Cannot attack the turn it is Special Summoned. You must pay 500 LP to declare an attack with this monster. If \"Toon World\" on the field is destroyed, destroy this card. Can attack your opponent directly, unless they control a Toon monster, in which case this card must target a Toon monster for its attacks.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && (len(g.monsters(g.player).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      })) >= 2));
    },
    cost: async (g) => {
      let $0;
      let pool = g.monsters(g.player).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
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
}, { name: "Blue-Eyes Toon Dragon" });
