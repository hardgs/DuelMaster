// GENERATED from 8198620.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(8198620, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Monsters cannot be destroyed by battle with this card.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Dragonecro Nethersoul Dragon" });
