// GENERATED from 83104731.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(83104731, (c) => {
  c.continuous({
    props: ["piercing"],
    appliesTo: (g, t) => {
      return (t.uid === g.card.uid);
    },
    description: "If this card attacks a Defense Position monster, inflict piercing battle damage.",
  });
}, { name: "Ancient Gear Golem" });
