// GENERATED from 2091298.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2091298, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "damage_step",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during the Damage Step of either player's turn, when a \"Constellar\" monster you control is attacking or being attacked: You can detach 1 Xyz Material from this card; that monster gains 1000 ATK, until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 1000,
        dur: "end_turn",
      });
    },
  });
}, { name: "Constellar Praesepe" });
