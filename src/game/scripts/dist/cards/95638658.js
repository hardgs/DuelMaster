// GENERATED from 95638658.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(95638658, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Shooting Star Bow - Ceal",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "The equipped monster loses 1000 ATK, but it can attack your opponent directly.",
    stat: {
      atk: -1000,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "Shooting Star Bow - Ceal" });
