// GENERATED from 82108372.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(82108372, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 200 ATK for each Fairy-Type monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (200 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            race: "Fairy",
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Mudora" });
