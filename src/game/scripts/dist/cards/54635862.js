// GENERATED from 54635862.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(54635862, (c) => {
  c.trigger({
    range: ["hand"],
    speed: 1,
    event: "attack_declared",
    description: "When an opponent's monster declares an attack: You can Special Summon this card from your hand.",
    condition: (g) => {
      return (((g.attack != null) && (g.attack.player !== g.player)) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Your opponent's monsters cannot attack any monsters, except this one.",
    props: ["cannot_attack"],
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && t.isMonster());
    },
  });
}, { name: "Gentlemander" });
