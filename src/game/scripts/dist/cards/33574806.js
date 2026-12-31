// GENERATED from 33574806.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(33574806, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 100 ATK for each \"Elemental HERO\" monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (100 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["elemental hero"],
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Elemental HERO Escuridao" });
