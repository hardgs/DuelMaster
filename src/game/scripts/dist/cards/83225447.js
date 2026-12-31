// GENERATED from 83225447.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(83225447, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Stim-Pack",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "The equipped monster gains 700 ATK. During each of your Standby Phases, the equipped monster loses 200 ATK.",
    stat: {
      atk: 700,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "Stim-Pack" });
