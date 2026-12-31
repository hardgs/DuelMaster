// GENERATED from 38129297.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38129297, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects (but you can only use each effect of \"Double Interlock\" once per turn); ● Fusion Summon 1 Fusion Monster from your Extra Deck, by banishing its materials from your GY, including a \"Rokket\" monster.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Ritual Summon 1 Ritual Monster from your hand, by banishing monsters from your G"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "extraSummon",
          kind: "ritual",
          sel: {
            t: "search",
            who: "me",
            where: "hand",
            filter: {
              kind: "monster",
              isRitual: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          mats: {
            t: "cards",
            who: "me",
            where: "grave",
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
}, { name: "Double Interlock" });
