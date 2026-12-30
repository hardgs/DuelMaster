// GENERATED from 21887175.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(21887175, (c) => {
  c.continuous({
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return (t.uid === g.card.uid);
    },
    description: "Your opponent cannot target this card with card effects.",
  });
}, { name: "Mekk-Knight Crusadia Avramax" });
