// GENERATED from 22377815.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22377815, (c) => {
  c.ignition({
    range: ["monster"],
    description: "While this card is face-up on the field, you can Normal Summon it to have it be treated as an Effect Monster with this effect: ● When this card destroys an opponent's monster by battle and sends it to the Graveyard, they discard 1 random card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
    },
  });
}, { name: "Aquarian Alessa" });
