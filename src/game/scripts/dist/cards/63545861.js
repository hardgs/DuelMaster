// GENERATED from 63545861.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63545861, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During the turn this card is activated, if an opponent's monster battles a \"Constellar\" monster, and the opponent's monster is not destroyed, shuffle it into the Deck at the end of the Damage Step.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Constellar Meteor" });
