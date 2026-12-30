// GENERATED from 52098461.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52098461, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Return it to the Deck and destroy all cards on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Wrath of Neos" });
