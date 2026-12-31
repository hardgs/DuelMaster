// GENERATED from 75153328.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(75153328, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Target 1 face-up non-Link Monster you control and 1 Link Monster your opponent controls; switch control of those monsters.",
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
          notLink: true,
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Packet Swap" });
