// GENERATED from 32202803.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(32202803, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Other Beast, Beast-Warrior, and Winged Beast-Type monsters you control cannot be destroyed by battle.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Winged Beast",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Bujingi Wolf" });
