// GENERATED from 87669904.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87669904, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Discard 1 card, and if you do, Special Summon as many \"Dual Avatar Spirit Tokens\" as possible (Warrior/LIGHT/Level 2/ATK 0/DEF 0), also for the rest of this turn you cannot Special Summon monsters from the Extra Deck, except Fusion Monsters, and all Tokens you control cannot be Tributed and are dest",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Fusion Summon 1 \"Dual Avatar\" Fusion Monster from your Extra Deck, using monster"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "extraSummon",
          kind: "fusion",
          sel: {
            t: "search",
            who: "me",
            where: "extra",
            filter: {
              names: ["dual avatar"],
              kind: "monster",
              isFusion: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          mats: {
            t: "cards",
            who: "me",
            where: ["hand", "monster"],
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Dual Avatar Invitation" });
