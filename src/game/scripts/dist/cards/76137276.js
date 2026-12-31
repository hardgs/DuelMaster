// GENERATED from 76137276.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76137276, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Discard 1 card and chain this card to a Spell Card you activated. Whenever that Spell Card is sent to the Graveyard, return it to its owner's hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          kind: "spell",
        },
      });
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Spell Reclamation" });
