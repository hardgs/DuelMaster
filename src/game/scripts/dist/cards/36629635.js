// GENERATED from 36629635.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36629635, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is sent from the hand or field to the GY: You can Special Summon 3 \"White Fluff Tokens\" (Plant/WIND/Level 1/ATK 0/DEF 0) in Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 3,
        name: "White Fluff Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "WIND",
        pos: "defense",
      });
    },
  });
}, { name: "Dandy Whitelion" });
