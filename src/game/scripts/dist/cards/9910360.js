// GENERATED from 9910360.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(9910360, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 500 ATK for each \"Treeborn Frog\" in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (500 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["treeborn frog"],
          },
        }, g)));
      },
    },
  });
}, { name: "D.3.S. Frog" });
