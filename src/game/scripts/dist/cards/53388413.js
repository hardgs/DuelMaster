// GENERATED from 53388413.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(53388413, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All face-up \"Saber\" monsters you control gain 400 ATK.",
    stat: {
      atk: 400,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["saber"],
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Commander Gottoms, Swordmaster" });
