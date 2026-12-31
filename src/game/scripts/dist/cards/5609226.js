// GENERATED from 5609226.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(5609226, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tuner's Barrier",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Select 1 face-up Tuner monster you control. That monster cannot be destroyed by battle or by card effects, until the End Phase of the next turn.",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Tuner's Barrier" });
