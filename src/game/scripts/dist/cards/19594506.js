// GENERATED from 19594506.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19594506, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can discard this card to the Graveyard to add 1 \"Neo Space\" from your Deck or Graveyard to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "grave"],
          filter: {
            names: ["neo space"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Neo Space Pathfinder" });
