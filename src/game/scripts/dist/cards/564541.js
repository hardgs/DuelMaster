// GENERATED from 564541.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(564541, (c) => {
  c.ignition({
    range: ["grave"],
    description: "If this card is in your Graveyard during your Standby Phase and you control no monsters, you can Special Summon this card in Attack Position.",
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
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    mandatory: true,
    description: "If this card is Special Summoned with this effect, remove it from play when it is removed from the field.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Totem Dragon" });
