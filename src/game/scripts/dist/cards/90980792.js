// GENERATED from 90980792.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(90980792, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    mandatory: true,
    description: "If this card is Summoned: Target 1 face-up monster on the field; it loses 800 ATK.",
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
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: -800,
        dur: "end_turn",
      });
    },
  });
}, { name: "Dark Jeroid" });
