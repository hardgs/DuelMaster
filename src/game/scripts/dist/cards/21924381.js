// GENERATED from 21924381.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(21924381, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When a face-up \"Heroic\" monster you control is targeted for an attack: Target another face-up Level 4 or lower \"Heroic\" monster you control; double its ATK during this Battle Phase, then switch the attack target to it and conduct damage calculation, but monsters cannot be destroyed by this battle.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["heroic"],
          kind: "monster",
          levelMax: 4,
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "scaleStat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "atk",
        factor: 2,
        dur: "permanent",
      });
    },
  });
}, { name: "Heroic Advance" });
