// GENERATED from 62121.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(62121, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "flipped",
    mandatory: true,
    description: "FLIP: All Zombie-Type monsters gain 200 ATK and DEF.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            race: "Zombie",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 200,
        dur: "end_turn",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "These effects last as long as this card is face-up on the field.",
    operation: (g) => {
    },
  });
}, { name: "Castle of Dark Illusions" });
