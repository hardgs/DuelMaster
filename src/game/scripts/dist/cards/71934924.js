// GENERATED from 71934924.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(71934924, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Swift Samurai Storm!",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Each turn, after the first time a \"Six Samurai\" monster you control battles, all \"Six Samurai\" monsters you control gain 300 ATK until the end of this turn.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["six samurai"],
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Swift Samurai Storm!" });
