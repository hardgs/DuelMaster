// GENERATED from 54261783.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54261783, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can shuffle up to 5 \"Ghostrick\" cards from your GY and/or banishment into the Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "banished",
          filter: {
            names: ["ghostrick"],
          },
          n: {
            min: 1,
            max: 5,
          },
        },
        pos: "shuffle",
      });
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If this card in your possession is sent to your GY by an opponent's card: You can change all monsters your opponent controls to face-down Defense Position. The monsters that were, cannot change their battle positions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "facedown",
      });
    },
  });
}, { name: "Ghostrick Freeze" });
