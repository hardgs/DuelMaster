// GENERATED from 19747827.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok, kit_target } from '../kit.js';

export default defineCard(19747827, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    mandatory: true,
    description: "If this card is Special Summoned: Target 1 other face-up monster on the field; equip this card to it.",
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
        who: "both",
        filter: {
          kind: "monster",
          faceUp: true,
          excludeSelf: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Red-Eyes Black Dragon Sword" });
