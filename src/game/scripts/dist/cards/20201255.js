// GENERATED from 20201255.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20201255, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 1 \"Gladiator Beast\" monster from your hand or GY, with a different Type from the monsters you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["gladiator beast"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "indestructible_battle",
        dur: "end_turn",
        both: false,
      });
    },
  });
}, { name: "Gladiator Beast's Comeback" });
