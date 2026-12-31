// GENERATED from 74163487.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(74163487, (c) => {
  c.continuous({
    range: ["monster"],
    description: "if another Link Monster is Link Summoned: This card cannot be destroyed by battle or card effects for the rest of this turn.",
    props: ["indestructible_battle", "indestructible_effect"],
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a Link Monster, that was Link Summoned using this card as material, is destroyed by an opponent's card effect, while this card is in the GY (except during the Damage Step): You can Special Summon this card.",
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
}, { name: "Restoration Point Guard" });
