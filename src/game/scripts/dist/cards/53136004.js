// GENERATED from 53136004.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(53136004, (c) => {
  c.ignition({
    range: ["grave"],
    description: "You can banish both 1 face-up Spellcaster-Type monster you control, except this card, and 1 \"Spellbook\" card from your Graveyard to target 1 face-up monster your opponent controls; take control of that target until the End Phase.",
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
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "control",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        who: "me",
      });
    },
  });
}, { name: "Emperor of Prophecy" });
