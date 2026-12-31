// GENERATED from 62701967.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(62701967, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 1 Dinosaur monster; this card gains 500 ATK.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          race: "Dinosaur",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 500,
        dur: "end_turn",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If this card destroys an opponent's monster by battle and sends it to the GY: This card gains 300 ATK.",
    stat: {
      atk: 300,
    },
  });
}, { name: "Jurrac Tyrannus" });
