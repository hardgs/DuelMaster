// GENERATED from 70875955.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70875955, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can Special Summon 1 \"Mecha Phantom Beast Token\" (Machine-Type/WIND/Level 3/ATK 0/DEF 0). During each player's End Phase, Tribute 1 Token or \"Mecha Phantom Beast\" monster, or send this card to the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Mecha Phantom Beast",
        atk: 0,
        def: 0,
        level: 3,
        attribute: "WIND",
      });
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Aerial Recharge" });
