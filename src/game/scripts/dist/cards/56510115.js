// GENERATED from 56510115.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56510115, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Apply these effects, in sequence, based on the number of face-up \"Solfachord\" Pendulum Monsters with different names in your Extra Deck.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["3+: \"Solfachord\" Pendulum Monsters you control gain ATK equal to their own Pendu", "5+: You can destroy 1 card your opponent controls, then if you have an odd Pendu", "7+: You can Special Summon 1 \"GranSolfachord\" monster from your Extra Deck."], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["extra", "deck"],
            filter: {
              names: ["gransolfachord"],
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
}, { name: "Solfachord Symphony" });
