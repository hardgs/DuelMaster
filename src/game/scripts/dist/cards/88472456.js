// GENERATED from 88472456.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(88472456, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card cannot attack your opponent directly.",
    props: ["cannot_attack"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    description: "If this card destroys a monster by battle: This card loses 200 ATK.",
    condition: (g) => {
      return kit_self_ok(g, "by");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: -200,
        dur: "end_turn",
      });
    },
  });
}, { name: "Zombyra the Dark" });
