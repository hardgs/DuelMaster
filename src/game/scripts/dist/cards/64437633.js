// GENERATED from 64437633.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64437633, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Special Summon 1 \"Gishki\" Ritual Monster from your hand. It cannot attack, and is returned to the hand during the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["gishki"],
            kind: "monster",
            isRitual: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "cannot_attack",
        dur: "end_turn",
      });
    },
  });
}, { name: "Aquamirror Illusion" });
