// GENERATED from 23166823.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23166823, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card is Normal or Pendulum Summoned: You can add 1 face-up \"Zefra\" monster from your Extra Deck to your hand, except \"Ritual Beast Tamer Zefrawendi\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            names: ["zefra"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Ritual Beast Tamer Zefrawendi" });
