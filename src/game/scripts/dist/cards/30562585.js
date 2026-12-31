// GENERATED from 30562585.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(30562585, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "Activate only if you have no cards in your hand. Select 1 \"Infernity\" monster in your Graveyard. Special Summon it, and destroy all face-up monsters on the field with ATK lower than the Special Summoned monster's ATK. You cannot conduct your Battle Phase during the same turn you activate this card.",
    condition: (g) => {
      return (len(g.hand(g.player)) === 0);
    },
    operation: async (g) => {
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
    },
  });
}, { name: "ZERO-MAX" });
