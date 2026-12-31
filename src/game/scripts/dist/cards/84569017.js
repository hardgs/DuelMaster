// GENERATED from 84569017.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(84569017, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 100 ATK for each of your banished Fish, Sea Serpent, and Aqua-Type monsters.",
    stat: {
      atk: (g, t) => {
        return (100 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "banished",
          filter: {
            race: "Sea Serpent",
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Spearfish Soldier" });
