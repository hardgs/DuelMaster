// GENERATED from 55838342.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55838342, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon this card as an Effect Monster (Insect/EARTH/Level 2/ATK 300/DEF 2100).",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
  c.activate({
    description: "You can add 1 \"World Legacy\" card from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["world legacy"],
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
}, { name: "Crusadia Krawler" });
