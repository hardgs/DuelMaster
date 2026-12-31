// GENERATED from 91107093.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(91107093, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Electromagnetic Shield",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Level 3 or lower Defense Position Thunder-Type monsters you control cannot be destroyed by battle. Destroy this card if you control a face-up Attack Position monster.",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Thunder",
        kind: "monster",
        levelMax: 3,
      }, t, g));
    },
  });
}, { name: "Electromagnetic Shield" });
