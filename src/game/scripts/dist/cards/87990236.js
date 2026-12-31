// GENERATED from 87990236.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87990236, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Send 1 \"Darklord\" monster from your hand or face-up field to the GY; take control of 1 face-up monster your opponent controls until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "control",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        who: "me",
      });
    },
  });
}, { name: "Darklord Enchantment" });
