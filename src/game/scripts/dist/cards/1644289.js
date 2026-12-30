// GENERATED from 1644289.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(1644289, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It cannot be targeted by the opponent's monster effects or Trap effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "cannot_be_targeted",
        dur: "end_turn",
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "You can add 1 \"Vylon\" Spell Card from your Deck to your hand.",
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
            names: ["vylon"],
            exclude: "deck",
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
}, { name: "Vylon Segment" });
