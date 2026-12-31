// GENERATED from 54326448.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(54326448, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Once per turn, you can Tribute 1 face-up Pyro-Type monster you control to have all \"Flamvell\" monsters on the field gain 800 ATK until the End Phase.",
    stat: {
      atk: 800,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["flamvell"],
        race: "Pyro",
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Flamvell Archer" });
