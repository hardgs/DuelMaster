// GENERATED from 9762295.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9762295, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Show 2 or 3 Normal Monster Cards in your hand, Deck, face-up field, and/or GY, apply the appropriate effect based on the number shown, then if you showed a card in your hand by this effect, you can draw 1 card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["2: Special Summon 1 Level 8 or lower non-Effect Fusion Monster from your Extra D", "3: Special Summon 1 \"Zenet\" monster from your Deck or 1 Normal Monster from your"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["extra", "deck"],
            filter: {
              kind: "monster",
              levelMax: 8,
              isFusion: true,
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
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["deck", "grave"],
            filter: {
              names: ["zenet"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Return Journey to the Light \"Zenet\"" });
