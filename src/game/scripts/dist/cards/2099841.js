// GENERATED from 2099841.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(2099841, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Smile World",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All face-up monsters currently on the field gain 100 ATK for each monster currently on the field, until the end of this turn.",
    stat: {
      atk: 100,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
        faceUp: true,
      }, t, g);
    },
  });
}, { name: "Smile World" });
