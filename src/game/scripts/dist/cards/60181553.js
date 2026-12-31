// GENERATED from 60181553.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(60181553, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Level 4 or lower monsters you control cannot be destroyed by card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
        levelMax: 4,
      }, t, g));
    },
  });
}, { name: "Mira the Star-Bearer" });
