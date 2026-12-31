// GENERATED from 55584558.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55584558, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Choose 1 monster on the field, and until the end of the next turn, it cannot be destroyed by battle. After choosing a card, then you can apply the following effect.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Discard 1 card, and if you do, Special Summon 1 Level 1 \"Purrely\" monster from y", "Gains 300 ATK/DEF for each material attached to it."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "discard",
          n: 1,
          filter: [],
        });
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["purrely"],
              kind: "monster",
              level: 1,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: 300,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Purrely Delicious Memory" });
