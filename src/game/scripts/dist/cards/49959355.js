// GENERATED from 49959355.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(49959355, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can target 1 face-up monster on the field; discard 1 card, and if you do, increase that target's Level by 1.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
      await kit_op(g, {
        op: "level",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: 1,
        dur: "end_turn",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can target 1 face-up monster on the field; monsters you control cannot attack for the rest of this turn, except Zombie monsters, also send 1 Zombie monster from your Deck to the GY, and if you do, increase that target's Level by 1.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            race: "Zombie",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "level",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: 1,
        dur: "end_turn",
      });
    },
  });
}, { name: "Uni-Zombie" });
