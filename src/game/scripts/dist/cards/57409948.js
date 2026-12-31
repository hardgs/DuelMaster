// GENERATED from 57409948.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(57409948, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "flipped",
    mandatory: true,
    description: "FLIP: Pick up and see 1 face-down Defense Position Monster Card on your opponent's side of the field.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If it is an Effect Monster, destroy it (its Flip Effect is not activated), and if the card is not, return it to its original position.",
    operation: async (g) => {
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
}, { name: "Bombardment Beetle" });
