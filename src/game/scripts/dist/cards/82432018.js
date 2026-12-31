// GENERATED from 82432018.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(82432018, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Mask of Brutality",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "The equipped monster gains 1000 ATK and loses 1000 DEF. During each of your Standby Phases, pay 1000 LP or destroy this card.",
    stat: {
      atk: 1000,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "Mask of Brutality" });
