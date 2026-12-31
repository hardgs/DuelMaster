// GENERATED from 98143165.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(98143165, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Synchro Boost",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "The equipped monster gains 500 ATK, and its Level is increased by 1.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "Synchro Boost" });
