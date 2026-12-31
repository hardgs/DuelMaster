// GENERATED from 78835747.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_target } from '../kit.js';

export default defineCard(78835747, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "All LIGHT monsters you control gain 300 ATK.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        attribute: "LIGHT",
        kind: "monster",
      }, t, g));
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can target 1 face-up monster you control; this turn, it can attack all Special Summoned monsters your opponent controls, once each.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Performapal Kaleidoscorp" });
