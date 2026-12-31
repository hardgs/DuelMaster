// GENERATED from 50621530.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(50621530, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 500 ATK for each face-up Tuner monster on the field.",
    stat: {
      atk: (g, t) => {
        return (500 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            isTuner: true,
            faceUp: true,
          },
        }, g)));
      },
    },
  });
}, { name: "Powered Tuner" });
