// GENERATED from 35552985.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35552985, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control no face-up monsters, or the only face-up monsters you control are LIGHT Fiend monsters: Special Summon 1 \"Fiendsmith Token\" (Fiend/LIGHT/Level 1/ATK 0/DEF 0), also you cannot declare attacks for the rest of this turn, except with Fiend monsters. If a face-up \"Fiendsmith\" monster(s) yo",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Fiendsmith",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "LIGHT",
      });
      await kit_op(g, {
        op: "setCard",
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
}, { name: "Fiendsmith's Sanct" });
