// GENERATED from 42899204.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42899204, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 2,
    event: "special_summoned",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent Special Summons a monster(s): Activate this card by targeting 1 of those Summoned monsters in Attack Position, with less ATK than an \"Evil Eye\" monster you control; take control of that monster. When that monster leaves the field, destroy this card. While \"Evil Eye of Selene\" is i",
    condition: (g) => {
      return (g.event.player !== g.player);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "control",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        who: "me",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Evil Eye Mesmerism" });
