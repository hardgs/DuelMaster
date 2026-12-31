// GENERATED from 19451302.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(19451302, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Serpent Suppression",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Face-up Attack Position monsters with 0 ATK your opponent controls cannot be destroyed by battle with \"Reptilianne\" monsters.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        kind: "monster",
        atk: 0,
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Serpent Suppression" });
