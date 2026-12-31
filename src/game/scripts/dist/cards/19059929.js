// GENERATED from 19059929.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(19059929, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Fire Formation - Gyokkou",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "While this card is face-up on the field, that Set card cannot be activated. All Beast-Warrior-Type monsters you control gain 100 ATK.",
    stat: {
      atk: 100,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Beast-Warrior",
        kind: "monster",
        faceUp: false,
      }, t, g));
    },
  });
}, { name: "Fire Formation - Gyokkou" });
