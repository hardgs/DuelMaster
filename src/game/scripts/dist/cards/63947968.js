// GENERATED from 63947968.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(63947968, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_started",
    mandatory: true,
    description: "If this card battles a monster, neither can be destroyed by that battle.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: (g) => {
    },
  });
  c.quick({
    range: ["monster"],
    speed: 3,
    description: "If your opponent activates a card or effect, while this card is a Continuous Spell (except during the Damage Step): You can Special Summon this card, then you can gain LP equal to half the ATK of 1 monster on the field.",
    condition: (g) => {
      return (((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Fiend Reflection of the Millennium" });
