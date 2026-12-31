// GENERATED from 30494314.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(30494314, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "When this card is Special Summoned from the Graveyard by the effect of a Zombie-Type monster: You can target 1 face-up Zombie-Type monster you control; detach 1 Xyz Material from a monster on the field, and if you do, increase the targeted monster's Level by 1 and its ATK by 300 (even if the targeti",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          race: "Zombie",
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: 1,
        dur: "end_turn",
      });
    },
  });
}, { name: "Red-Headed Oni" });
