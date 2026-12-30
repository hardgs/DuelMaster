// GENERATED from 80559548.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(80559548, (c) => {
  c.ignition({
    range: ["monster"],
    description: "change this card to Defense Position, and if you do, that target loses 800 ATK until the end of this turn.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "self",
        },
        pos: "defense",
      });
    },
  });
}, { name: "Speedroid Razorang" });
