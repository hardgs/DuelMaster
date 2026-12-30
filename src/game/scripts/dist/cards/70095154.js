// GENERATED from 70095154.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(70095154, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls a monster and you control none: Special Summon this card from your hand.",
    condition: (g) => {
      return (((len(g.monsters(g.opponent)) > 0) && (len(g.monsters(g.player)) === 0)) && (g.freeMonsterZones() > 0));
    },
    operation: (g) => {
      g.specialSummon(g.card);
    },
  });
}, { name: "Cyber Dragon" });
