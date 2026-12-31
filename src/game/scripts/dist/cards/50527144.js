// GENERATED from 50527144.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(50527144, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Ghostrick Vanish",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Reveal 1 \"Ghostrick\" monster in your hand; this turn, \"Ghostrick\" cards you control, and face-down Defense Position monsters you control, cannot be targeted by, or be destroyed by, card effects.",
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["ghostrick"],
        kind: "monster",
        faceUp: false,
      }, t, g));
    },
  });
}, { name: "Ghostrick Vanish" });
