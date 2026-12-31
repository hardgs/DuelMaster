// GENERATED from 82994509.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(82994509, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    description: "When this card is destroyed by battle and sent to the Graveyard, Special Summon 1 \"Horseytail Token\" (Plant-Type/WIND/Level 1/ATK 0/DEF 0) to your opponent's side of the field in Defense Position.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Horseytail",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "WIND",
        pos: "defense",
      });
    },
  });
}, { name: "Horseytail" });
