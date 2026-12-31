// GENERATED from 7548747.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(7548747, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target 1 \"Magistus\" monster you control; equip it with 1 \"Magistus\" monster, except a Level 4 monster, from your Extra Deck, GY, or face-up field. If you have at least 1 each \"Magistus\" Fusion, Synchro, Xyz, and Link Monsters in your GY, you can equip it with 1 non-\"Magistus\" Fusion, Synchro, Xyz, o",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["magistus"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Magistus Theurgy" });
