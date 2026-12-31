// GENERATED from 77527210.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(77527210, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All monsters your opponent controls lose 300 ATK during their Battle Phase only.",
    stat: {
      atk: -300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Soul of Purity and Light" });
