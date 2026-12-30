// GENERATED from 38033121.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(38033121, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Gains 300 ATK for each Dark Magician / Magician of Black Chaos in either Graveyard.",
    stat: {
      atk: (g, t) => {
        let n = len(g.cards({
          player: "both",
          location: "grave",
          filter: (x) => {
            return ((x.name === "Dark Magician") || (x.name === "Magician of Black Chaos"));
          },
        }));
        return (300 * n);
      },
    },
  });
}, { name: "Dark Magician Girl" });
