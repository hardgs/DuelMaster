// GENERATED from 48770333.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(48770333, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) to your opponent's side of the field in Attack Position, by Tributing 1 monster they control. If your opponent controls a \"Kaiju\" monster, you can Special Summon this card (from your hand) in Attack Position. You can only control 1 \"Kaiju\" monster. Once per turn: You can remove 3 Kaiju Counters from anywhere on the field; your opponent's cards and effects cannot be activated for the rest of this turn, also this card can make up to 3 attacks on monsters during each Battle Phase this turn.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.opponentOf(g.player)) > 0) && (len(g.monsters(g.player).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      })) >= 1));
    },
    cost: async (g) => {
      let $0;
      let pool = g.monsters(g.player).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      });
      if ((len(pool) < 1)) {
        return false;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Tribute 1 monster(s)",
      });
      if ((len(ts) < 1)) {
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
}, { name: "Thunder King, the Lightningstrike Kaiju" });
