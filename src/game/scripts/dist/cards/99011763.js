// GENERATED from 99011763.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(99011763, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "link_summoned",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Link Summoned using 2 DARK monsters with different names as material, it gains this effect.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["You can Tribute 1 monster, then target 1 face-up card on the field; place 1 Patr"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "tribute",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "counter",
          mode: "add",
          kind: "Patrol",
          n: 1,
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Beat Cop from the Underworld" });
