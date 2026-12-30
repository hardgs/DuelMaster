// GENERATED from 36415522.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(36415522, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can negate the attack, and if you do, Special Summon 1 \"Performapal\" monster from your Deck, but its effects are negated.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
  c.activate({
    description: "You can send this card to the Graveyard;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendSelfGrave",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "noBattleDamage",
        who: "me",
      });
    },
  });
}, { name: "Performapal Pinch Helper" });
