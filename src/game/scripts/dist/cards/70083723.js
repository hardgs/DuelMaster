// GENERATED from 70083723.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(70083723, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card cannot be destroyed by battle with a monster that has 2000 or more ATK.",
    props: ["indestructible_battle"],
  });
  c.continuous({
    range: ["monster"],
    description: "This card gains 200 ATK for each \"Naturia\" monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (200 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["naturia"],
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Naturia Dragonfly" });
