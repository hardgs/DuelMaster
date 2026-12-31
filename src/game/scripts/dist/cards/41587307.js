// GENERATED from 41587307.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(41587307, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Broken Bamboo Sword",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "The equipped monster gains 0 ATK.",
    stat: {
      atk: 0,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "Broken Bamboo Sword" });
