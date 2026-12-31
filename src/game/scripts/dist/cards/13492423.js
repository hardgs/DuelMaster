// GENERATED from 13492423.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13492423, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When this card is Normal or Flip Summoned: You can Special Summon 1 \"Photon Caesar\" from your hand or Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["photon caesar"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Photon Caesar" });
