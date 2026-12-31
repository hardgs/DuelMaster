// GENERATED from 37301660.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(37301660, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "WINDS OF VICTORY",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "The equipped monster gains 300 ATK, also it becomes WIND.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "WINDS OF VICTORY" });
