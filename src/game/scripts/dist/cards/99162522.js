// GENERATED from 99162522.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(99162522, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "(This card is always treated as a \"Rescue-ACE\" card.)\nIf you control a \"Rescue-ACE\" monster: Target 1 Effect Monster your opponent controls; destroy it, then, if you currently control \"Rescue-ACE Hydrant\", your opponent cannot activate the effects of that destroyed monster, or of monsters with its s",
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
    operation: async (g) => {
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
}, { name: "EXTINGUISH!" });
