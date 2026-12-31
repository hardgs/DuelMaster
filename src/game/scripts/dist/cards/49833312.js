// GENERATED from 49833312.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(49833312, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Activate only when your opponent declares a direct attack while you control no monsters. Negate that attack and Special Summon 1 \"Morphtronic\" monster from your hand.",
    condition: (g) => {
      return (len(g.monsters(g.player)) === 0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["morphtronic"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Morphtronics, Scramble!" });
