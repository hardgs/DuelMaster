// GENERATED from 96434581.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(96434581, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Target 1 \"Crusadia\" monster you control; that \"Crusadia\" monster is unaffected by card effects this turn, except its own.",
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
          names: ["crusadia"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Crusadia Power" });
