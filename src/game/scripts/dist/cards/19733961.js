// GENERATED from 19733961.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(19733961, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If all \"Batteryman C\"(s) you control are in Attack Position, all Machine-Type monsters you control gain 500 ATK for each \"Batteryman C\" you control.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["batteryman c"],
        race: "Machine",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Batteryman C" });
