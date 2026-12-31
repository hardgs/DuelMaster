// GENERATED from 98266377.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(98266377, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 200 ATK for each \"Elemental HERO\" monster you control.",
    stat: {
      atk: (g, t) => {
        return (200 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["elemental hero"],
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Elemental HERO Heat" });
