// GENERATED from 73018302.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(73018302, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can send 1 card from your hand to the Graveyard to select and destroy 1 face-up monster your opponent controls.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "opponent",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          faceUp: true,
        },
        n: {
          min: 1,
          max: 99,
          all: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Hunter of Black Feathers" });
