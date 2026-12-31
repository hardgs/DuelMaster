// GENERATED from 97385276.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(97385276, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls a monster and you control no monsters, you can Special Summon this card (from your hand) as a Level 4 monster.",
    condition: (g) => {
      return ((len(g.monsters(g.player)) === 0) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Level Warrior" });
