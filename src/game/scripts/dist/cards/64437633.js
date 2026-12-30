// GENERATED from 64437633.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64437633, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 1 \"Gishki\" Ritual Monster from your hand.",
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
            names: ["gishki"],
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
          t: "target",
        },
        prop: "cannot_attack",
        dur: "end_turn",
      });
    },
  });
}, { name: "Aquamirror Illusion" });
