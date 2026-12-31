// GENERATED from 59371387.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(59371387, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "The Resolute Meklord Army",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All Attack Position \"Meklord Army\" monsters you control cannot be destroyed by battle, also their effects are negated.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["meklord army"],
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "The Resolute Meklord Army" });
