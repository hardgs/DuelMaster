// GENERATED from 7610394.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7610394, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 1 \"Familiar of the Evil Eye Token\" (Fiend/DARK/Level 1/ATK 400/DEF 400), or, if \"Evil Eye of Selene\" is in your Spell & Trap Zone",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "spelltrap",
            who: "me",
            kind: "spelltrap",
            attribute: "DARK",
            names: ["familiar of the evil eye token"],
            level: 1,
            atk: 400,
            isToken: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Evil Eye Reemergence" });
