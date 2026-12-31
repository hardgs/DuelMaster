// GENERATED from 5605529.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5605529, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Apply 1 of these effects. Unless you have a \"Vaalmonica\" card in your Pendulum Zone, your opponent chooses the effect.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Gain 500 LP, then you can place 1 card from your hand on the bottom of the Deck,", "Take 500 damage, then you can add 1 \"Vaalmonica\" Spell/Trap from your Deck to yo"], "Choose an effect");
      if ((opt === 1)) {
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
        await kit_op(g, {
          op: "draw",
          n: 2,
          who: "me",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["vaalmonica"],
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "Vaalmonica Scelta" });
