// GENERATED from 75524092.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(75524092, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Vicious Claw",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "The equipped monster gains 300 ATK. Then, destroy 1 monster, except the one that battled the equipped monster, and inflict 600 damage to your opponent. After that, Special Summon 1 \"Evil Token\" (Fiend-Type/DARK/Level 7/ATK 2500/DEF 2500) on your opponent's side of the field. During the turn this car",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "Vicious Claw" });
