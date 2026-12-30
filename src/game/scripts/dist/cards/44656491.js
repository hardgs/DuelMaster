// GENERATED from 44656491.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(44656491, (c) => {
  c.continuous({
    range: ["spell"],
    props: ["cannot_attack"],
    appliesTo: (g, t) => {
      return (t.atk >= 1500);
    },
    description: "Monsters with 1500 or more ATK cannot declare an attack.",
  });
  c.trigger({
    event: "phase_start",
    range: ["spell"],
    mandatory: true,
    description: "Once per turn, during your Standby Phase: pay 100 LP or destroy this card.",
    condition: (g) => {
      return ((g.event.phase === "standby") && (g.event.player === g.player));
    },
    operation: (g) => {
      if ((g.lp(g.player) >= 100)) {
        g.damage(g.player, 100, {
          reason: "cost",
        });
      } else {
        g.destroy(g.card);
      }
    },
  });
}, { name: "Messenger of Peace" });
