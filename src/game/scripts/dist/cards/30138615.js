// GENERATED from 30138615.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(30138615, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_started",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card battles a monster, neither can be destroyed by that battle.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: (g) => {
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
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Special Summoned, or at the end of the Battle Phase, if this card battled: You can equip 1 monster your opponent controls to this card as an Equip Spell.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Nightmare-Eyes Restrict" });
