// GENERATED from 96561011.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(96561011, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each Dragon-Type monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            race: "Dragon",
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Red-Eyes Darkness Dragon" });
