// GENERATED from 59011257.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(59011257, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "special_summoned",
    mandatory: true,
    description: "If a monster(s) is Special Summoned to your opponent's field, while this card is in the Monster Zone: Target 1 of them; give control of this card to that monster's controller, also that monster cannot be Tributed nor used as material for a Fusion, Synchro, Xyz or Link Summon while this monster is fa",
    condition: (g) => {
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: [],
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Fallin' Cheatah" });
