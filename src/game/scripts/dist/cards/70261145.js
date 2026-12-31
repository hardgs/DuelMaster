// GENERATED from 70261145.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(70261145, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While you control this face-up card, each time your opponent activates a Spell or Trap Card, all face-up \"Naturia\" monsters you control gain 500 ATK until the End Phase.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        names: ["naturia"],
        kind: "spell",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Naturia Tulip" });
