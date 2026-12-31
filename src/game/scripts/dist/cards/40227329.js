// GENERATED from 40227329.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(40227329, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "attack_declared",
    description: "When this card declares an attack, if your opponent's LP is 4000 or less: You can make this card gain ATK equal to your opponent's LP, until the end of this turn.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle, also you take no damage from battles involving this card.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 1 other monster; apply 1 of these effects until the end of this turn.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["This card can attack directly.", "Your opponent cannot activate cards or effects in the Spell & Trap Zones.", "Your opponent cannot activate card effects in their hand or GY."], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "lock",
          who: "opponent",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Go! - D/D/D Divine Zero King Rage" });
