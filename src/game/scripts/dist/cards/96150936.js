// GENERATED from 96150936.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(96150936, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While this card points to a \"Madolche\" monster, \"Madolche\" Spells/Traps you control cannot be destroyed by card effects, also neither player can target them with card effects.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["madolche"],
        kind: "spelltrap",
      }, t, g));
    },
  });
}, { name: "Madolche Fresh Sistart" });
