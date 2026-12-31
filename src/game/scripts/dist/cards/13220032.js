// GENERATED from 13220032.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(13220032, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All face-up LIGHT monsters you control gain 300 ATK for each Equip Card equipped to this card.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        attribute: "LIGHT",
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Vylon Charger" });
