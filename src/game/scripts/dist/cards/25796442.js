// GENERATED from 25796442.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(25796442, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Ritual Cage",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "You take no battle damage from attacks involving a Ritual Monster you control. Ritual Monsters you control cannot be targeted by, or destroyed by, monster effects.",
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
        isRitual: true,
      }, t, g));
    },
  });
}, { name: "Ritual Cage" });
