// GENERATED from 78437364.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(78437364, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card would be destroyed by battle or card effect, you can destroy 1 of your monsters this card points to instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Gouki The Great Ogre" });
