// GENERATED from 17832359.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(17832359, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Fairy Tale Prologue: Journey's Dawn\" from your Deck to your hand, or, if \"Fairy Tale Prologue: Journey's Dawn\" is in your field or GY",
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
            names: ["fairy tale prologue: journey's dawn"],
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
  c.ignition({
    range: ["monster"],
    description: "you can draw 1 card instead.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Wonko, Noble Knight of the Forest" });
