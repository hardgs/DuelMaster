// GENERATED from 87319876.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(87319876, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Once per turn, that Synchro Monster cannot be destroyed by battle.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
        isSynchro: true,
      }, t, g);
    },
  });
}, { name: "Trust Guardian" });
