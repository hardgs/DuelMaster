// GENERATED from 80555062.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(80555062, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While this card is in face-up Defense Position, other \"Bujin\" monsters you control cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["bujin"],
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Bujingi Warg" });
