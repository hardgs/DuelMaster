// GENERATED from 102380.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(102380, (c) => {
  c.ignition({
    range: ["hand"],
    description: "Cannot be Normal Summoned/Set. Must first be Special Summoned (from your hand) to your opponent's field by Tributing 2 monsters they control. You cannot Normal Summon/Set the turn you Special Summon this card. Once per turn, during your Standby Phase: Take 1000 damage.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.opponentOf(g.player)) > 0) && (len(g.monsters(g.player).filter((h) => {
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
      g.specialSummon(g.card, {
        player: g.opponentOf(g.player),
        position: "attack",
      });
    },
  });
}, { name: "Lava Golem" });
