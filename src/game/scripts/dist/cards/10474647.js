// GENERATED from 10474647.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(10474647, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If this is the only card in your hand: You can Special Summon this card.",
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
    range: ["monster"],
    speed: 1,
    event: "battle_started",
    mandatory: true,
    description: "If this card battles an opponent's monster, you take any battle damage your opponent would have taken from that battle.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: (g) => {
    },
  });
}, { name: "Depresspard" });
