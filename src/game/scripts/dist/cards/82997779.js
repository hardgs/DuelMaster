// GENERATED from 82997779.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82997779, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects; ● Set 1 \"Archfiend\" Trap from your Deck or GY. It can be activated this turn.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Ritual Summon 1 \"Archfiend\" Ritual Monster from your hand or face-up Extra Deck,"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "extraSummon",
          kind: "ritual",
          sel: {
            t: "search",
            who: "me",
            where: ["extra", "deck", "hand"],
            filter: {
              names: ["archfiend"],
              kind: "monster",
              isRitual: true,
              faceUp: true,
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
}, { name: "Archfiend's Usurpation" });
