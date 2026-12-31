// GENERATED from 22093873.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22093873, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["monster"],
    description: "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Masked HERO Divine Wind" });
