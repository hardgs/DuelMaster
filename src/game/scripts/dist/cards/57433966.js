// GENERATED from 57433966.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(57433966, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Discard 1 Level 5 or higher \"Danger!\" monster; add 1 Level 4 or lower \"Danger!\" monster from your Deck to your hand. You cannot Special Summon monsters for the rest of this turn after this card resolves, except \"Danger!\" monsters. Excitement! Mystery!\" per turn.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["danger!"],
          kind: "monster",
          levelMin: 5,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["danger!"],
            kind: "monster",
            levelMax: 4,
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
}, { name: "Danger! Excitement! Mystery!" });
