// GENERATED from 32022366.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(32022366, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Gravity Axe - Grarl",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "The equipped monster gains 500 ATK. Monsters your opponent controls cannot change their battle positions.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "Gravity Axe - Grarl" });
