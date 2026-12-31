// GENERATED from 96235944.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(96235944, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Void Breach",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "\"Infernoid\" monsters you control gain 100 ATK for each of your banished \"Infernoid\" monsters. If you control no monsters, or all monsters you control are Fiend monsters: You can activate 1 of these effects; ● Add 1 of your banished \"Infernoid\" monsters to your hand.",
    stat: {
      atk: 100,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Void Breach" });
