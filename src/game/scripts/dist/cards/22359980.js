// GENERATED from 22359980.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(22359980, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Halve the ATK of all monsters your opponent controls.",
  });
  c.continuous({
    range: ["spell"],
    description: "Halve the ATK of all monsters your opponent controls.",
    stat: {
      atk: (g, t) => {
        return (-Math.floor(t.baseAtk / 2));
      },
    },
    appliesTo: (g, t) => {
      return (((t.controller !== g.player) && (t.location === "monster")) && t.faceUp);
    },
  });
  c.trigger({
    event: "phase_start",
    range: ["spell"],
    mandatory: true,
    description: "During your End Phase, pay 2000 LP or destroy this card.",
    condition: (g) => {
      return ((g.event.phase === "end") && (g.event.player === g.player));
    },
    operation: async (g) => {
      if (((g.lp() > 2000) && await g.confirm(g.player, "Pay 2000 LP to keep Mirror Wall?"))) {
        g.damage(g.player, 2000, {
          reason: "cost",
        });
      } else {
        g.destroy(g.card);
      }
    },
  });
}, { name: "Mirror Wall" });
