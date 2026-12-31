// GENERATED from 87483942.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87483942, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When this card is flipped face-up: You can Special Summon any number of \"Ninja\" monsters, except \"Senior Silver Ninja\", from your hand and/or Graveyard in face-down Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["grave", "hand"],
          filter: {
            names: ["ninja", "senior silver ninja"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Senior Silver Ninja" });
