// GENERATED from 82385847.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(82385847, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls more monsters than you do, you can Special Summon this card (from your hand). You can only Special Summon \"Dinowrestler Pankratops\" once per turn this way. (Quick Effect): You can Tribute 1 \"Dinowrestler\" monster, then target 1 card your opponent controls; destroy it. You can only use this effect of \"Dinowrestler Pankratops\" once per turn.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && (len(g.monsters(g.opponentOf(g.player))) > len(g.monsters(g.player))));
    },
    operation: (g) => {
      g.specialSummon(g.card);
    },
  });
}, { name: "Dinowrestler Pankratops" });
