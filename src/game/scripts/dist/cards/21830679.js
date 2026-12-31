// GENERATED from 21830679.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(21830679, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Normal or Special Summoned: You can halve this card's ATK, and if you do, Special Summon 1 \"Clock Token\" (Cyberse/WIND/Level 1/ATK 0/DEF 0).",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "scaleStat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "atk",
        factor: 0.5,
        dur: "permanent",
      });
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Clock",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "WIND",
      });
    },
  });
}, { name: "Clock Wyvern" });
