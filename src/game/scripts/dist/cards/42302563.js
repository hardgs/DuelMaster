// GENERATED from 42302563.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42302563, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Main Phase (Quick Effect): You can Special Summon 1 Level 6 or lower \"Elfnote\" monster from your hand or GY, then you can reduce the Levels of all Level 4 or higher monsters on the field by 3 until the end of this turn, also you cannot Special Summon from the Extra Deck for the rest of th",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["grave", "hand"],
          filter: {
            names: ["elfnote"],
            kind: "monster",
            levelMax: 6,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "level",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            levelMin: 4,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: -3,
        dur: "end_turn",
      });
    },
  });
}, { name: "Elfnote Seraphim Strelitzia" });
