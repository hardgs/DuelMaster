// GENERATED from 93912845.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93912845, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Its effects are negated.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "negated_effects",
        dur: "permanent",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "opponent",
          where: "deck",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            race: "Fiend",
            attribute: "DARK",
            names: ["gift fiend tokens"],
            level: 3,
            atk: 1500,
            isToken: true,
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Revival Gift" });
