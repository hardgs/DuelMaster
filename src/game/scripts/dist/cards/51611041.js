// GENERATED from 51611041.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51611041, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can Tribute 1 Effect Monster: Special Summon this card from your hand, then Special Summon 1 \"Epigonos Token\" (Level 1/ATK 0/ DEF 0) with the same Type and Attribute as the Tributed monster's original Type and Attribute.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "this card from your hand, then Special Summon 1 \"Epigonos",
        atk: 0,
        def: 0,
        level: 1,
      });
    },
  });
}, { name: "Epigonen, the Impersonation Invader" });
