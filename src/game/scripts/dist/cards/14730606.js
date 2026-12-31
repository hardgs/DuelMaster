// GENERATED from 14730606.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14730606, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If this face-up card you control is destroyed and sent to your Graveyard by an opponent's card effect: Draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Ivy Shackles" });
