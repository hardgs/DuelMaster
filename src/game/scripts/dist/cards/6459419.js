// GENERATED from 6459419.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6459419, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "Destroy all face-up \"Amazoness\" monsters you control. Then, you can Special Summon any number of Level 4 or lower \"Amazoness\" monsters from your Graveyard in face-up Defense Position, up to the number of monsters destroyed by this effect.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["amazoness"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["amazoness"],
            kind: "monster",
            levelMax: 4,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Amazoness Shamanism" });
