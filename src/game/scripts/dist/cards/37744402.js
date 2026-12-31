// GENERATED from 37744402.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(37744402, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "flipped",
    mandatory: true,
    description: "FLIP: While this card is face-up on the field, take control of 1 WIND monster your opponent controls.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "control",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            attribute: "WIND",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        who: "me",
      });
    },
  });
}, { name: "Wynn the Wind Charmer" });
