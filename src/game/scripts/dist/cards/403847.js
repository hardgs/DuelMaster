// GENERATED from 403847.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(403847, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "The A. Forces",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All Warrior-Type monsters you control gain 200 ATK for each Warrior or Spellcaster-Type monster you control.",
    stat: {
      atk: 200,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Spellcaster",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "The A. Forces" });
