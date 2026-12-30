// GENERATED from 98263709.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98263709, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 4 or lower \"Galaxy\" monster from your Deck or Graveyard in face-down Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            faceUp: false,
            pos: "defense",
            names: ["galaxy"],
            levelMax: 4,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
    },
  });
}, { name: "Galaxy Mirror Sage" });
