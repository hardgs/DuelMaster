// GENERATED from 10024317.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(10024317, (c) => {
  c.ignition({
    range: ["spell"],
    description: "destroy it, and if you do, Set 1 \"Metalfoes\" Spell/Trap directly from your Deck.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "any",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can add 1 face-up \"Metalfoes\" Pendulum Monster from your Extra Deck to your hand, except \"Parametalfoes Melcaster\", but you cannot activate it, or cards with its name, to place it in the Pendulum Zones, for the rest of this turn, except by card effect.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            faceUp: true,
            names: ["metalfoes"],
            exclude: "extra deck",
            typeInc: "Pendulum",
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
}, { name: "Parametalfoes Melcaster" });
