// GENERATED from 59563768.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(59563768, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 400 ATK for each face-up Level 2 monster you control.",
    stat: {
      atk: (g, t) => {
        return (400 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
            level: 2,
            faceUp: true,
          },
        }, g)));
      },
    },
  });
}, { name: "Tenshin" });
