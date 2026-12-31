// GENERATED from 96553688.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(96553688, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can send this face-up card to the Graveyard to Special Summon 1 \"Phoenixian Cluster Amaryllis\" from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["phoenixian cluster amaryllis"],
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
}, { name: "Phoenixian Seed" });
