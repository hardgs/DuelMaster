// GENERATED from 95507060.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(95507060, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "All Plant-Type monsters you currently control gain 300 ATK for each Plant-Type monster currently in your Graveyard, until the end of this turn.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Plant",
        kind: "monster",
      }, t, g);
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "During the End Phase, destroy all Plant-Type monsters you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            race: "Plant",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Raging Mad Plants" });
