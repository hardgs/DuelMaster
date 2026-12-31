// GENERATED from 1689516.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(1689516, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "The Big March of Animals",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Until the end of this turn, all face-up Beast-Type monsters on your side of the field gain 200 ATK for each Beast-Type monster on your side of the field.",
    stat: {
      atk: 200,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Beast",
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "The Big March of Animals" });
