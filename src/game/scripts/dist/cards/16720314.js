// GENERATED from 16720314.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(16720314, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If your opponent controls a monster whose current ATK is higher than its original ATK, while you control no monsters: Draw 2 cards.",
    condition: (g) => {
      return ((len(g.monsters(g.player)) === 0) && (len(kit_candidates({
        t: "cards",
        who: "opponent",
        where: "field",
        filter: {
          kind: "monster",
        },
      }, g)) > 0));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Smile Potion" });
