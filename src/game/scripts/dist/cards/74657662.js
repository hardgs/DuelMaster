// GENERATED from 74657662.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74657662, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 600 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 600,
        def: 0,
        dur: "permanent",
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
}, { name: "Vylon Material" });
