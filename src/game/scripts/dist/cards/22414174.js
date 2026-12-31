// GENERATED from 22414174.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22414174, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a Synchro Monster is on the field: Draw 1 card, then, if 3 or more Synchro Monsters are on the field, you can draw 1 more card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Synchro Creed" });
