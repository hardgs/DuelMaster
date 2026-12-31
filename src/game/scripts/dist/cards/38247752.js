// GENERATED from 38247752.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(38247752, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "flipped",
    mandatory: true,
    description: "FLIP: Target 1 monster on the field; it cannot attack while this card is face-up on the field.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "cannot_attack",
        dur: "end_turn",
      });
    },
  });
}, { name: "Dark-Eyes Illusionist" });
