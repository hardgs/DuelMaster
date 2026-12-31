// GENERATED from 83962752.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(83962752, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Synchro Panic",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Activate only if a face-up Synchro Monster(s) you control is destroyed by battle or an opponent's card effect, by targeting 1 of them; Special Summon 1 Tuner and 1 or more non-Tuners from your GY, whose total Levels equal the targeted monster's, and if you do, they cannot be destroyed by battle or c",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
        nonTuner: true,
      }, t, g));
    },
  });
}, { name: "Synchro Panic" });
