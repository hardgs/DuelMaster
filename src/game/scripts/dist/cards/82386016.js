// GENERATED from 82386016.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(82386016, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you control a Beast, Beast-Warrior, or Winged Beast-Type monster: Draw 1 card for each of those Monster Types you control. You cannot activate other Spell/Trap Cards or effects during the turn you activate this card.",
    condition: (g) => {
      return (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          race: "Beast",
          kind: "monster",
        },
      }, g)) > 0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "The Big Cattle Drive" });
