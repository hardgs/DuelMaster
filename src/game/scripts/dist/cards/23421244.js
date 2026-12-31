// GENERATED from 23421244.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23421244, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "While you have no cards in your hand and this card is in Attack Position, it cannot be destroyed by battle.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_battle",
        dur: "end_turn",
      });
    },
  });
}, { name: "Reborn Zombie" });
