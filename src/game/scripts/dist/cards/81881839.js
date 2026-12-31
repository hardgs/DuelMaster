// GENERATED from 81881839.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(81881839, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can target 2 Level 6 or lower monsters with the same name on the field; their Levels are doubled. At the start of the Battle Phase: You can target 1 \"Cipher\" monster you control; choose 1 other face-up monster on the field, and its name becomes that \"Cipher\" monster's, until the End Phase.",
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
          names: ["cipher"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Double Exposure" });
