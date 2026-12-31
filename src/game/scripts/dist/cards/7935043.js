// GENERATED from 7935043.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(7935043, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Aegis of the Ocean Dragon Lord",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Until the End Phase, face-up Level 3 or lower WATER monsters you control cannot be destroyed by battle or by card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        attribute: "WATER",
        kind: "monster",
        levelMax: 3,
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Aegis of the Ocean Dragon Lord" });
