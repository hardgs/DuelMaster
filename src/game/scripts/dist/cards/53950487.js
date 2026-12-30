// GENERATED from 53950487.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53950487, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can inflict 200 damage to your opponent for each \"Battlewasp\" monster you control.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 200,
        who: "opponent",
      });
    },
  });
}, { name: "Battlewasp - Halberd the Charge" });
