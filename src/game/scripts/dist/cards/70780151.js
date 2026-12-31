// GENERATED from 70780151.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(70780151, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    description: "If this card destroys a monster by battle and sends it to the Graveyard: Gain LP equal to that monster's original ATK in the Graveyard.",
    condition: (g) => {
      return kit_self_ok(g, "by");
    },
    operation: (g) => {
    },
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "when a Spell/Trap Card is activated that targets exactly 1 Psychic-Type monster (and no other cards): You can pay 1000 LP; negate the activation, and if you do, destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
      await kit_op(g, {
        op: "destroy",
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
}, { name: "Thought Ruler Archfiend" });
