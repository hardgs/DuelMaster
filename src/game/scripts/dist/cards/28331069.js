// GENERATED from 28331069.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(28331069, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can take 1 \"Photon\" monster from your Deck, and either Special Summon it in Defense Position or attach it to this card as material.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "both",
          where: "deck",
          filter: {
            where: "deck",
            who: "both",
            kind: "monster",
            pos: "defense",
            names: ["photon"],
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
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can detach 3 materials from this card;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 3,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Neo Galaxy-Eyes Photon Dragon - Photon Howling" });
