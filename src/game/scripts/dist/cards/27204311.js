// GENERATED from 27204311.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27204311, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Main Phase, if your opponent Normal or Special Summoned 5 or more monsters this turn (Quick Effect): You can Tribute as many face-up monsters on the field as possible, and if you do, Special Summon this card from your hand, then Special Summon 1 \"Primal Being Token\" (Rock/LIGHT/Level 11/A",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "this card from your hand, then Special Summon 1 \"Primal Being",
        atk: 0,
        def: 0,
        level: 11,
        attribute: "LIGHT",
      });
    },
  });
}, { name: "Nibiru, the Primal Being" });
