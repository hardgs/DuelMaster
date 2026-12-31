// GENERATED from 52900379.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(52900379, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If 2 or more face-up \"Blackwing\" monsters you control were destroyed this turn, you can Special Summon this card (from your hand).",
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
    mandatory: true,
    description: "If this card is sent to the Graveyard as a Synchro Material: Gain 600 LP.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Blackwing - Brisote the Tailwind" });
