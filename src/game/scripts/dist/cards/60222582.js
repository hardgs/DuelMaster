// GENERATED from 60222582.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(60222582, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control a Level 5 or higher \"Photon\" or \"Galaxy\" monster: Special Summon 1 Level 5 or higher \"Photon\" or \"Galaxy\" monster from your Deck in Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["photon", "galaxy"],
            kind: "monster",
            levelMin: 5,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Galaxy Expedition" });
