// GENERATED from 55554175.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(55554175, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "attack_declared",
    mandatory: true,
    description: "When an opponent's monster declares a direct attack, this card is destroyed.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "destroyed",
    mandatory: true,
    description: "If this card is destroyed by its own Pendulum Effect: End the Battle Phase.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["hand"],
    description: "You can discard this card, then target 1 card in your Pendulum Zone; its Pendulum Scale becomes 1 until the end of this turn.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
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
        who: "me",
        filter: [],
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Performapal Classikuriboh" });
