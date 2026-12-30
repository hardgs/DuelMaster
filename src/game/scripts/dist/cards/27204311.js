// GENERATED from 27204311.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(27204311, (c) => {
  c.quick({
    range: ["hand"],
    description: "If the opponent Normal/Special Summoned 5+ monsters this turn (approximated: they control 5+ face-up monsters): Tribute all face-up monsters, Special Summon this card to their field and inflict 100 damage per Tribute.",
    condition: (g) => {
      return ((len(g.monsters(g.opponentOf(g.player)).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      })) >= 5) && (g.freeMonsterZones(g.opponentOf(g.player)) > 0));
    },
    cost: (g) => {
    },
    operation: (g) => {
      let $0;
      let all = g.monsters("both").filter((h) => {
        return (!(T(truthy(h.raw.faceDown))) && (h.uid !== g.card.uid));
      });
      let cnt = len(all);
      $0 = all;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        g.sendToGrave(m, {
          reason: "tribute",
        });
      }
      if ((g.freeMonsterZones(g.opponentOf(g.player)) > 0)) {
        g.specialSummon(g.card, {
          player: g.opponentOf(g.player),
          position: "attack",
        });
      }
      if (T(truthy(cnt))) {
        g.damage(g.opponentOf(g.player), (cnt * 100));
      }
    },
  });
}, { name: "Nibiru, the Primal Being" });
