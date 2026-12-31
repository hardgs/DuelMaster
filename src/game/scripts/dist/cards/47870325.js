// GENERATED from 47870325.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(47870325, (c) => {
  c.quick({
    range: ["hand", "set"],
    speed: 3,
    description: "When this card is activated: Each player can banish up to 5 Spells from their own GY, face-down. If a monster declares an attack: The attacked player activates this effect;\n● You (the attacked player) can randomly add 1 of your cards banished by this card's effect to your hand, then you can discard ",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: "grave",
          filter: [],
          n: {
            min: 1,
            max: 5,
          },
        },
      });
    },
  });
}, { name: "Smile Action" });
