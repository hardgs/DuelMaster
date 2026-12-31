// GENERATED from 48386462.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48386462, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can activate 1 of these effects; ● Destroy this card, then draw 1 card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Discard 1 card, then draw 1 card.", "During the End Phase of this turn, draw 1 card."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "discard",
          n: 1,
          filter: [],
        });
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
    },
  });
}, { name: "The Cuckoo Commanded to Croon" });
