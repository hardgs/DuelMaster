// GENERATED from 40133511.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(40133511, (c) => {
  c.continuous({
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return (t.uid === g.card.uid);
    },
    description: "Once per turn: You can banish up to 3 monsters from your Graveyard; this card gains 300 ATK for each, until the end of your opponent's turn.",
  });
}, { name: "Bazoo the Soul-Eater" });
