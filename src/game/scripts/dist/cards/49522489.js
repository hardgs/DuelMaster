// GENERATED from 49522489.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(49522489, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each \"T.A.D.P.O.L.E.\" in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
        }, g)));
      },
    },
  });
}, { name: "Beelze Frog" });
