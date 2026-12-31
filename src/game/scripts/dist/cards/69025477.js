// GENERATED from 69025477.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69025477, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While you control a face-up \"Six Samurai\" monster with a different name, this card can attack your opponent directly.",
    props: ["direct_attack"],
  });
  c.ignition({
    range: ["monster"],
    description: "If this card would be destroyed, you can destroy another face-up \"Six Samurai\" monster you control instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["six samurai"],
            kind: "monster",
            faceUp: true,
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "The Six Samurai - Yariza" });
