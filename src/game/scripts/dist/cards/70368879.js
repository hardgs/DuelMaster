// GENERATED from 70368879.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70368879, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Draw 1 card, then your opponent gains 1000 LP.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Upstart Goblin" });
