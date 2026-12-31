// GENERATED from 40502912.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(40502912, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While this Special Summoned card is on the field, \"Melodious\" monsters you control cannot be targeted by card effects, or be destroyed by battle.",
    props: ["cannot_be_targeted", "indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["melodious"],
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Aria the Melodious Diva" });
