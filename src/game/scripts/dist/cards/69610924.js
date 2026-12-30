// GENERATED from 69610924.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(69610924, (c) => {
  c.continuous({
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return (t.uid === g.card.uid);
    },
    description: "2 Level 3 monsters\nOnce per turn: You can detach 1 Xyz Material from this card; this card gains 500 ATK. If this card has no Xyz Material, it cannot attack your opponent directly.",
  });
}, { name: "Number 17: Leviathan Dragon" });
