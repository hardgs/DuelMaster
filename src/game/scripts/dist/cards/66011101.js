// GENERATED from 66011101.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(66011101, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can detach 2 materials from this card, then activate 1 of the following effects; ● Skip your next Draw Phase, also draw 2 cards, then discard 1 card.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 2,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Skip your next Main Phase 1, also Special Summon 1 monster from your GY in Defen", "Skip the Battle Phase of your next turn, also double the ATK of 1 monster you co"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "defense",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "scaleStat",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          key: "atk",
          factor: 2,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Number 60: Dugares the Timeless" });
