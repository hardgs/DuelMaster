// GENERATED from 11074235.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(11074235, (c) => {
  c.ignition({
    range: ["grave", "banished"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a Spell/Trap you control leaves the field because of an opponent's effect, and is now in the GY or banished (except during the Damage Step): You can Special Summon this card from your GY (if it was there when that Spell/Trap left) or hand (even if not), then you can Set 1 Spell/Trap that is banis",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Mana Dragon Zirnitron" });
