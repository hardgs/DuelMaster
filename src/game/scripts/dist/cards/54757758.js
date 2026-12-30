// GENERATED from 54757758.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(54757758, (c) => {
  c.continuous({
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return (t.uid === g.card.uid);
    },
    description: "Your opponent cannot target this card with card effects.",
  });
}, { name: "Mudragon of the Swamp" });
