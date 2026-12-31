// GENERATED from 83705073.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(83705073, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While you control this card, Special Summoned by the effect of a \"Valkyrie\" card, all face-up monsters your opponent controls lose 1000 ATK.",
    stat: {
      atk: -1000,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        names: ["valkyrie"],
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Valkyrie Erda" });
