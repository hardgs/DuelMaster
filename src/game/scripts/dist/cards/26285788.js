// GENERATED from 26285788.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26285788, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can only activate 1 \"Trial and Tribulation\" per turn. During the End Phase of the turn this card was activated, apply this effect, depending on the number of monsters you Tributed from the field and from your hand this turn, except Tokens.\n● 1: Draw 1 card.\n● 2: Add 2 monsters from your Graveyar",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            kind: "monster",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            faceUp: true,
          },
          n: {
            min: 1,
            max: 3,
          },
        },
      });
    },
  });
}, { name: "Trial and Tribulation" });
