// GENERATED from 42463414.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(42463414, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All Fish, Sea Serpent, and Aqua-Type monsters you control gain 400 ATK.",
    stat: {
      atk: 400,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Sea Serpent",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Spined Gillman" });
