// GENERATED from 30042158.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30042158, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can send 1 card from your hand to the Graveyard to draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Cyber Ouroboros" });
