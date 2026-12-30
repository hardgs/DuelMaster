// GENERATED from 63364266.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op } from '../kit.js';

export default defineCard(63364266, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "earth warrior-type synchro monster on the field (other than this card)",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "earth warrior-type synchro monster on the field (other than this card)",
        }));
      },
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 300 ATK for each EARTH Warrior-Type Synchro Monster on the field (other than this card).",
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon that monster to your side of the field, but its ATK becomes halved.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Goyo Chaser" });
