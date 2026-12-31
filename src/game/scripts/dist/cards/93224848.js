// GENERATED from 93224848.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(93224848, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Activate only while you have 2 or more cards in your hand, and control a face-up \"Uria, Lord of Searing Flames\" or \"Hamon, Lord of Striking Thunder\". Send your entire hand to the Graveyard to Special Summon 3 \"Phantasmal Martyr Tokens\" (Fiend-Type/DARK/Level 1/ATK 0/DEF 0) in Attack Position.",
    condition: (g) => {
      return (len(g.hand(g.player)) >= 2);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "token",
        count: 3,
        name: "Phantasmal Martyr Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "DARK",
      });
    },
  });
}, { name: "Phantasmal Martyrs" });
