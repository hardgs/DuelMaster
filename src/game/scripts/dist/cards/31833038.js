// GENERATED from 31833038.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(31833038, (c) => {
  c.continuous({
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return (t.uid === g.card.uid);
    },
    description: "Neither player can target this card with monster effects.",
  });
}, { name: "Borreload Dragon" });
