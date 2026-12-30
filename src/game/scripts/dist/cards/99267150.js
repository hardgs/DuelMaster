// GENERATED from 99267150.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(99267150, (c) => {
  c.continuous({
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return (t.uid === g.card.uid);
    },
    description: "5 Dragon monsters\r\nMust be Fusion Summoned. Cannot be destroyed by battle with a DARK, EARTH, WATER, FIRE, or WIND monster.",
  });
}, { name: "Five-Headed Dragon" });
