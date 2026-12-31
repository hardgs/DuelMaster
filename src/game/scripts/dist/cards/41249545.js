// GENERATED from 41249545.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(41249545, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 500 ATK for each \"Grass Phantom\" in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (500 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["grass phantom"],
          },
        }, g)));
      },
    },
  });
}, { name: "Grass Phantom" });
