// GENERATED from 1546123.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(1546123, (c) => {
  c.continuous({
    props: ["piercing"],
    appliesTo: (g, t) => {
      return (t.uid === g.card.uid);
    },
    description: "If this card attacks a Defense Position monster, inflict piercing battle damage.",
  });
}, { name: "Cyber End Dragon" });
