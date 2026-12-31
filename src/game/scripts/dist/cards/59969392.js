// GENERATED from 59969392.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(59969392, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Zombie monsters you control cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Zombie",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Archfiend Zombie-Skull" });
