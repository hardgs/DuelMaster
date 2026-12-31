// GENERATED from 8814959.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(8814959, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls more monsters than you do, you can Special Summon this card (from your hand).",
    condition: (g) => {
      return ((len(g.monsters(g.opponent)) > len(g.monsters(g.player))) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Evilswarm Mandragora" });
