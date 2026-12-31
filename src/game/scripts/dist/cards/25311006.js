// GENERATED from 25311006.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25311006, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If your opponent has activated a monster effect during your Main Phase this turn: Activate 1 of these effects; ● Draw 2 cards.",
    condition: (g) => {
      return ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Take control of 1 monster your opponent controls until the End Phase.", "Look at your opponent's hand, and choose 1 card from it to shuffle into the Deck"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "control",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          who: "me",
        });
      }
    },
  });
}, { name: "Triple Tactics Talent" });
