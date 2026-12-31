// GENERATED from 9794980.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(9794980, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Level 9 monsters you control cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
        level: 9,
      }, t, g));
    },
  });
}, { name: "Knightmare Incarnation Idlee" });
