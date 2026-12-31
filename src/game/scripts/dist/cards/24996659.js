// GENERATED from 24996659.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(24996659, (c) => {
  c.continuous({
    range: ["monster"],
    description: "\"Watt\" monsters you control cannot be destroyed by battle while they are attacking.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Wattkiwi" });
