// GENERATED from 76419637.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76419637, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your opponent's End Phase, if your opponent has more cards in their hand than you do: They discard 1 card.",
    condition: (g) => {
      return ((g.phase === "end") && !((g.isMyTurn != null && g.isMyTurn !== false)));
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["You can detach 1 Xyz Material from this card; inflict 300 damage to your opponen"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "damage",
          n: 300,
          who: "opponent",
        });
      }
    },
  });
}, { name: "CXyz Battleship Cherry Blossom" });
