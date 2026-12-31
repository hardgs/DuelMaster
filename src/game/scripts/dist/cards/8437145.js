// GENERATED from 8437145.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(8437145, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "Target 1 \"Infernoid\" monster you control; that target is unaffected by the opponent's card effects this turn. If an \"Infernoid\" monster(s) you control would be destroyed by a card effect, you can banish this card from your Graveyard instead of destroying 1 of those monsters.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["infernoid"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Void Seer" });
