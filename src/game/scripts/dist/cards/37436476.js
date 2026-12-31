// GENERATED from 37436476.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(37436476, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Molten Whirlwind Wall",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All face-up \"Laval\" monsters you control gain 100 ATK for each \"Laval\" monster in your Graveyard.",
    stat: {
      atk: 100,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["laval"],
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Molten Whirlwind Wall" });
