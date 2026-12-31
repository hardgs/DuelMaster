// GENERATED from 82627406.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(82627406, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "You can discard this card; \"Magician Girl\" monsters you currently control gain 300 ATK and DEF for each \"Magician Girl\" monster with different names on the field and in the Graveyards, until the end of this turn.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 300,
        dur: "end_turn",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Spellcaster-Type monsters you control cannot be destroyed by card effects, and your opponent cannot target them with card effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            race: "Spellcaster",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_effect",
        dur: "end_turn",
      });
    },
  });
}, { name: "Kiwi Magician Girl" });
