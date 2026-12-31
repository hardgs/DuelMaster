// GENERATED from 32919136.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32919136, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Activate this card by targeting an opponent's monster; equip this card to it. Take control of it. Destroy this card unless you control an \"Archfiend\" card. During each of your opponent's Standby Phases: You take 800 damage.",
    operation: async (g) => {
      await kit_op(g, {
        op: "control",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        who: "me",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "damage",
        n: 800,
        who: "me",
      });
    },
  });
}, { name: "Falling Down" });
