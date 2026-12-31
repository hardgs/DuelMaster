// GENERATED from 62777823.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(62777823, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "(This card is always treated as a \"Rescue-ACE\" card.)\nIf you control a \"Rescue-ACE\" monster: Target 1 Effect Monster your opponent controls; this turn, that Effect Monster cannot attack, also its effects are negated. If you control \"Rescue-ACE Hydrant\" at resolution of this effect, that monster also",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
          isEffect: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "CONTAIN!" });
