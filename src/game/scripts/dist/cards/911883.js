// GENERATED from 911883.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(911883, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you control no monsters: Special Summon 1 Level 4 or lower Normal Monster from the Deck.",
    condition: (g) => {
      return (len(g.monsters(g.player)) === 0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
            levelMax: 4,
            isNormal: true,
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
}, { name: "Unexpected Dai" });
