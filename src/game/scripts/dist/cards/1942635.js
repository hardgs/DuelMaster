// GENERATED from 1942635.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(1942635, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "While you control a Token, your opponent's monsters cannot target \"Generaider\" Effect Monsters for attacks. If a \"Generaider\" Effect Monster is destroyed by battle: Your opponent draws 1 card.",
    condition: (g) => {
      return (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          kind: "monster",
          isToken: true,
        },
      }, g)) > 0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "opponent",
      });
    },
  });
}, { name: "Generaider Boss Loot" });
