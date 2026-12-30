// GENERATED from 63545861.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63545861, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "shuffle it into the Deck at the end of the Damage Step.",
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
}, { name: "Constellar Meteor" });
