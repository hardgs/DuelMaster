// GENERATED from 90464188.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90464188, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effects of Spell and Trap Cards that target only 1 face-up DARK monster you control, and destroy them.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "spelltrap",
          filter: {
            attribute: "DARK",
            kind: "spelltrap",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        prop: "negated_effects",
        dur: "permanent",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Obsidian Dragon" });
