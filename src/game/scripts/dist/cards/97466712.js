// GENERATED from 97466712.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(97466712, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls no monsters, you can Special Summon this card (from your hand).",
    condition: (g) => {
      return ((len(g.monsters(g.opponent)) === 0) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Hack Worm" });
