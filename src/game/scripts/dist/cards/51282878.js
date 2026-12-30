// GENERATED from 51282878.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51282878, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can send the top card of your Deck to the GY, then, if it is a WATER monster, Special Summon this card from the GY.",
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
}, { name: "Fishborg Planter" });
