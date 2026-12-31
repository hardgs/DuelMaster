// GENERATED from 88283496.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88283496, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_started",
    description: "If this card battles a Level 4 or lower monster, after damage calculation: You can return that monster to the hand.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Garmr of the Nordic Beasts" });
