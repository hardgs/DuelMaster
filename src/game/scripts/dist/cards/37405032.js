// GENERATED from 37405032.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(37405032, (c) => {
  c.continuous({
    range: ["monster"],
    description: "(This card is always treated as a \"Marincess\" card.)\nLink Monsters that point to this card cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["hand"],
    description: "If you control a \"Trickstar\" or \"Marincess\" monster: You can Special Summon this card from your hand or GY.",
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
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    description: "If this card is sent to the GY as Link Material: You can look at all cards in your opponent's hand and all Set cards they control.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Trickstar Aqua Angel" });
