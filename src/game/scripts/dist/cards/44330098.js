// GENERATED from 44330098.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(44330098, (c) => {
  c.trigger({
    event: "damage_dealt",
    range: ["hand"],
    speed: 2,
    description: "When you take damage (and control no cards): Special Summon this card from your hand.",
    condition: (g) => {
      return (((g.event.player === g.player) && (len(g.cards({
        player: g.player,
        location: ["monster", "spell", "field"],
      })) === 0)) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      g.specialSummon(g.card);
    },
  });
}, { name: "Gorz the Emissary of Darkness" });
