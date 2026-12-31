// GENERATED from 81756619.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81756619, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "For the rest of this Duel, apply the following effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["You cannot activate monster effects in the hand.", "Monsters you control can make up to 2 attacks on monsters during each Battle Pha", "If your monster battles an opponent's monster, any battle damage it inflicts to "], "Choose an effect");
      if ((opt === 3)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["morganite"],
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            who: "both",
            where: "field",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "bottom",
        });
      }
    },
  });
}, { name: "Succumbing-Song Morganite" });
