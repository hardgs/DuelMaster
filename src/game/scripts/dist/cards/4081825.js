// GENERATED from 4081825.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4081825, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Change as many Defense Position monsters on the field as possible to face-up Attack Position, then Special Summon 1 \"Meklord\" monster from your Deck or Graveyard, but its effects are negated, also it is destroyed during the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "grave"],
          filter: {
            names: ["meklord"],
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
}, { name: "Chaos Infinity" });
