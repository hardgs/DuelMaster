// GENERATED from 93816465.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(93816465, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If you do, monsters you control cannot be destroyed by battle, and you take no Battle Damage, during this turn.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Zero Gardna" });
