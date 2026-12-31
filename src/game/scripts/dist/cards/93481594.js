// GENERATED from 93481594.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93481594, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects (but you can only use each effect of \"Solfachord Happiness\" once per turn); ● Discard 1 card, and if you do, add 2 \"Solfachord\" Pendulum Monsters with different Scales from your Deck to your hand, then you can Special Summon \"Solfachord\" Pendulum Monsters from your hand, ",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["During your Main Phase this turn, you can conduct 1 Pendulum Summon of a \"Solfac", "Special Summon 2 \"Solfachord\" cards from your Pendulum Zones."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "pendulumSummon",
        });
        await kit_op(g, {
          op: "pendulumSummon",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["solfachord"],
              kind: "monster",
            },
            n: {
              min: 2,
              max: 2,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Solfachord Happiness" });
