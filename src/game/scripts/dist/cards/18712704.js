// GENERATED from 18712704.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(18712704, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Activate only when an \"Infernity\" monster is selected as an attack target while you have no cards in your hand. Destroy the attacking monster and Special Summon 1 \"Infernity\" monster from your Graveyard.",
    condition: (g) => {
      return (len(g.hand(g.player)) === 0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["infernity"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Infernity Force" });
