// GENERATED from 58053438.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(58053438, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Negate that effect, then if you have a Trap in your GY",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "me",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
          },
          n: {
            min: 0,
            max: 0,
          },
        }, {
          t: "chain",
          who: "opponent",
          kind: "monster",
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
    },
  });
  c.activate({
    description: "you can add 1 \"Dominus\" card from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["dominus"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Songs of the Dominators" });
