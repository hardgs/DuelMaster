// GENERATED from 47247792.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(47247792, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "fusion_summoned",
    description: "If this card is Fusion Summoned: You can add 1 \"Magnet\" Normal, Quick-Play, or Field Spell from your Deck to your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["magnet"],
            kind: "spell",
            isQuickPlay: true,
            isFieldSpell: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can send 1 Level 8 \"Magna Warrior\" monster from your Deck to the GY; immediately after this effect resolves, Normal Summon 1 Level 4 or lower \"Magnet Warrior\" monster.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          names: ["magna warrior"],
          race: "Warrior",
          kind: "monster",
          level: 8,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Conduction Warrior Plasma Magnum" });
