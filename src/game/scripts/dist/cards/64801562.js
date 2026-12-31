// GENERATED from 64801562.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64801562, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "destroyed",
    description: "If the equipped monster's ATK is 1300 or higher, this card is destroyed. The monster equipped with this card is not destroyed as a result of battle or by the effect of a card that targets the monster. (Damage calculation is applied normally.)",
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "atk",
        value: 1300,
      });
    },
  });
}, { name: "Heart of Clear Water" });
