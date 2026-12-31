// GENERATED from 95004025.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95004025, (c) => {
  c.quick({
    range: ["monster"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when your opponent activates a card or effect while you control this Tribute Summoned monster (Quick Effect): You can add 1 \"True Draco\" or \"True King\" monster from your Deck to your hand.",
    condition: (g) => {
      return ((g.chainLink != null) && (g.chainLink.player !== g.player));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["true draco", "true king"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Majesty Maiden, the True Dracocaster" });
