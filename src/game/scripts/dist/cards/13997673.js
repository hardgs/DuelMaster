// GENERATED from 13997673.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13997673, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Reveal 1 \"Iron Core of Koa'ki Meiru\" in your hand and discard 1 \"Koa'ki Meiru\" monster to activate this card. Draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["koa'ki meiru"],
          kind: "monster",
        },
      });
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Core Compression" });
