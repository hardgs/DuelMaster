// GENERATED from 84536654.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(84536654, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "return it to the Extra Deck, then Special Summon from your Extra Deck, 1 \"Masked HERO\" monster with the same Level as that monster's original Level, but with a different name.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          names: ["hero"],
          isFusion: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toExtra",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Form Change" });
