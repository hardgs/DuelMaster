// GENERATED from 27527047.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(27527047, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Face-up \"Ice Barrier\" monsters you control cannot be targeted by effects of your opponent's Effect Monsters.",
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["ice barrier"],
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Secret Guards of the Ice Barrier" });
