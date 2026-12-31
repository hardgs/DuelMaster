// GENERATED from 15951532.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(15951532, (c) => {
  c.continuous({
    range: ["monster"],
    description: "\"Amazoness\" monsters you control cannot be destroyed by battle.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Amazoness Queen" });
