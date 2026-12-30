// GENERATED from 52340444.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(52340444, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 1 \"Sky Striker Ace Token\" (Warrior/DARK/Level 1/ATK 0/DEF 0) in Defense Position, which cannot be Tributed, and if you have 3 or more Spells in your GY when this effect resolves, the Token's ATK/DEF become 1500 instead.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
        },
        n: {
          min: 0,
          max: 0,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            pos: "defense",
            attribute: "DARK",
            names: ["sky striker ace token"],
            level: 1,
            atk: 0,
            isToken: true,
          },
          n: {
            min: 3,
            max: 99,
            minOnly: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Sky Striker Mecha - Hornet Drones" });
