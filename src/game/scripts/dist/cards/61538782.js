// GENERATED from 61538782.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61538782, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "destroyed",
    description: "When this card destroys an opponent's monster by battle and sends it to the Graveyard: Equip the destroyed monster to this card. This card gains ATK equal to the combined ATK of the monsters equipped to it by this effect.",
    operation: async (g) => {
      await kit_op(g, {
        op: "statPer",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        source: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
        },
        key: "atk",
        dur: "end_turn",
      });
    },
  });
}, { name: "Truckroid" });
