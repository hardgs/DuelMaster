// GENERATED from 86516889.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(86516889, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target any number of face-down Defense Position monsters you control; change them to face-up Defense Position, count the number of \"Ghostrick\" monsters among them, and if you do, change up to that many face-up monsters your opponent controls to face-down Defense Position (min. 1).",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 99,
          all: true,
        },
        where: "monster",
        who: "me",
        filter: {
          kind: "monster",
          faceUp: false,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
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
        pos: "facedown",
      });
    },
  });
}, { name: "Ghostrick Scare" });
