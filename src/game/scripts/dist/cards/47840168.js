// GENERATED from 47840168.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_check_cond, kit_op } from '../kit.js';

export default defineCard(47840168, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card, but banish it when it leaves the field.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "hand",
          who: "me",
          kind: "monster",
          names: ["right-hand shark"],
        },
        n: {
          min: 1,
          max: 1,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
  c.continuous({
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card cannot be destroyed by card effects.",
  });
}, { name: "Left-Hand Shark" });
