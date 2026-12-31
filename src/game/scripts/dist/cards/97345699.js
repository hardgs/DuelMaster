// GENERATED from 97345699.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97345699, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If your opponent controls 2 or more monsters than you do: They can send any number of monsters they control to the GY, after which you apply the following effect based on the number of monsters your opponent controls.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["0: Your LP becomes halved.", "1: Your opponent gains 2000 LP.", "2: Banish all cards in your opponent's hand face-up, until the End Phase.", "3+: Your opponent cannot activate monster effects this turn."], "Choose an effect");
      if ((opt === 3)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "opponent",
            where: "hand",
            filter: {
              faceUp: true,
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
      if ((opt === 4)) {
        await kit_op(g, {
          op: "lock",
          who: "opponent",
          kind: "monster",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Vesper Girsu" });
