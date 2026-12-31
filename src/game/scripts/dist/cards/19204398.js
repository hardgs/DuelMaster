// GENERATED from 19204398.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(19204398, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 200 ATK for each LIGHT monster in your opponent's Graveyard.",
    stat: {
      atk: (g, t) => {
        return (200 * len(kit_candidates({
          t: "cards",
          who: "opponent",
          where: "grave",
          filter: {
            attribute: "LIGHT",
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Ally of Justice Light Gazer" });
