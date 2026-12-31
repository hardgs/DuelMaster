// GENERATED from 20855340.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20855340, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If this card you control is destroyed and sent to your Graveyard: You can Special Summon 1 \"Evolsaur\" monster from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["evolsaur"],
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
}, { name: "Evoltile Pleuro" });
