// GENERATED from 55763552.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(55763552, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "flipped",
    mandatory: true,
    description: "FLIP: Destroy all face-up \"Dragon Capture Jar\"(s) on the field.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["dragon capture jar"],
            race: "Dragon",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Dragon Piper" });
