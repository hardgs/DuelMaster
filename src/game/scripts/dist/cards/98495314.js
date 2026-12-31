// GENERATED from 98495314.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98495314, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "The equipped monster gains 500 ATK/DEF.",
    stat: {
      atk: 500,
      def: 500,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If this card is sent to your GY: Place it on top of your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "top",
      });
    },
  });
}, { name: "Sword of Deep-Seated" });
