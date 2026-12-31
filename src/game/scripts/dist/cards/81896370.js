// GENERATED from 81896370.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81896370, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If you Tribute Summon this card by Tributing a WIND monster, return all Spell and Trap Cards on the field to the owners' hands.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tributeSummon",
        sel: {
          t: "self",
        },
        tributes: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            attribute: "WIND",
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Swift Birdman Joe" });
