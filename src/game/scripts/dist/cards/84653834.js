// GENERATED from 84653834.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(84653834, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "ESP Amplifier",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All face-up Psychic-Type monsters you controlled when this card was activated gain 300 ATK for each of your Psychic-Type monsters that is removed from play when this card resolves.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Psychic",
        kind: "monster",
        faceUp: true,
      }, t, g);
    },
  });
}, { name: "ESP Amplifier" });
