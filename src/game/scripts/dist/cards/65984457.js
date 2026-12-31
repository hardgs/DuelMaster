// GENERATED from 65984457.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65984457, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card was Special Summoned by the effect of a \"Gladiator Beast\" monster, at the end of any Battle Phase that this card attacked or was attacked, you can return it to the Deck to draw 1 card.",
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
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Gladiator Beast Torax" });
