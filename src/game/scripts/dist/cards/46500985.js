// GENERATED from 46500985.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(46500985, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Metamorformation",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All \"Metalfoes\" monsters you control gain 300 ATK and DEF. While a \"Metalfoes\" card is in your Pendulum Zone, \"Metalfoes\" monsters you control, except Effect Monsters, are unaffected by your opponent's card effects.",
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["metalfoes"],
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Metamorformation" });
