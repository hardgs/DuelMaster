// GENERATED from 19578592.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(19578592, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "The equipped monster gains 1000 ATK, also its effects are negated.",
    stat: {
      atk: 1000,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your Standby Phase: Inflict 500 damage to the controller of the equipped monster.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Axe of Fools" });
