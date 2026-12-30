// GENERATED from 89810518.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89810518, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Send 1 card from your hand to the Graveyard and select 1 face-up monster your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Reptilianne Medusa" });
