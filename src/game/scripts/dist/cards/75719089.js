// GENERATED from 75719089.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(75719089, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Target 1 \"Noble Knight\" monster you control; equip it with 1 Equip Spell from your Deck that can equip to that target.",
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
          names: ["noble knight"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Glory of the Noble Knights" });
