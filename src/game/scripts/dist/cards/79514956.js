// GENERATED from 79514956.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(79514956, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Special Summoned \"Melodious\" monsters you control cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["melodious"],
        kind: "monster",
      }, t, g));
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If this card was Special Summoned, all Fairy-Type monsters you control gain 300 ATK.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Fairy",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Elegy the Melodious Diva" });
