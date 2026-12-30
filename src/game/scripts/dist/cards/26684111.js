// GENERATED from 26684111.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26684111, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "you can gain 500 LP for each \"Hyperion\" and \"The Agent\" monster you control.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 500,
        who: "me",
      });
    },
  });
}, { name: "The Sacred Waters in the Sky" });
