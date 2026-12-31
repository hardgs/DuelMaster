// GENERATED from 79777187.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(79777187, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Bubble Barrier",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Each \"Performapal\" and \"Performage\" monster you control cannot be destroyed by battle or card effect once per turn. You take no battle damage from attacks involving \"Performapal\" and \"Performage\" monsters you control.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["performapal", "performage"],
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Bubble Barrier" });
