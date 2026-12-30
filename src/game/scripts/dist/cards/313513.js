// GENERATED from 313513.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(313513, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can Special Summon up to 1 \"Ancient Gear Golem\" from your hand and 1 from your Deck, ignoring the Summoning conditions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["ancient gear golem"],
          },
          n: {
            min: 0,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            who: "me",
            kind: "monster",
            names: ["ancient gear golems"],
            exclude: "ancient gear golems",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Spell Gear" });
