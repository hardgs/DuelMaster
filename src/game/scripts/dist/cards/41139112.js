// GENERATED from 41139112.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(41139112, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Pay 1000 LP; roll a six-sided die and apply the result.\n● 1 or 2: Immediately after this effect resolves, you can Normal Summon 1 monster.\n● 3 or 4: You can Special Summon 1 monster from your GY.\n● 5 or 6: You can Special Summon 1 Level 5 or higher monster from your hand.\nYou can only activate 1 \"Su",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            kind: "monster",
            levelMin: 5,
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
}, { name: "Summon Dice" });
