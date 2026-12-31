// GENERATED from 60967717.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(60967717, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When you activate this card: You can take 1 Level 4 or lower \"Myutant\" monster from your Deck, and either add it to your hand or Special Summon it. If a Level 8 or higher \"Myutant\" monster(s) you control would be destroyed by card effect, you can banish this card you control instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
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
}, { name: "Myutant Expansion" });
