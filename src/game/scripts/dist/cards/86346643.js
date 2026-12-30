// GENERATED from 86346643.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(86346643, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Send 1 card from the top of your Deck to the Graveyard;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Rainbow Neos" });
