// GENERATED from 24413299.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24413299, (c) => {
  c.ignition({
    range: ["monster"],
    description: "look at your opponent's hand, then if they have the declared card in their hand, apply 1 of these effects.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "revealHand",
        who: "opponent",
      });
    },
  });
}, { name: "The Suppression Pluto" });
