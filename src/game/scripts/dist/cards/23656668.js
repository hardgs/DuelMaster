// GENERATED from 23656668.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(23656668, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card in the Extra Monster Zone cannot be destroyed by battle with a monster in the Main Monster Zone.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Gravity Controller" });
