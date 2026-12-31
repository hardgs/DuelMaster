// GENERATED from 36693940.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(36693940, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 \"Edge Imp\" or \"Fluffal\" monster in your Graveyard; Special Summon it, and if you do, it can be treated as a \"Frightfur\" monster for a Fusion Summon.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["edge imp", "fluffal"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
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
}, { name: "Designer Frightfur" });
