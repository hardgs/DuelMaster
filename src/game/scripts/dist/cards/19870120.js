// GENERATED from 19870120.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(19870120, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "March of the Monarchs",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Tribute Summoned monsters you control cannot be targeted by, or destroyed by, card effects. You cannot Special Summon monsters from the Extra Deck.",
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "March of the Monarchs" });
