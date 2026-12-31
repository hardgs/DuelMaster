// GENERATED from 1799464.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(1799464, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Special Summoned: You can Special Summon 1 \"Moult Token\" (Insect/EARTH/Level 3/ATK 0/DEF 0).",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Moult",
        atk: 0,
        def: 0,
        level: 3,
        attribute: "EARTH",
      });
    },
  });
}, { name: "Transcicada" });
