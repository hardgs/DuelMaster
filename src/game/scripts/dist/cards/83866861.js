// GENERATED from 83866861.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op } from '../kit.js';

export default defineCard(83866861, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon that monster to your field, but its ATK is halved.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "monster you control that is owned by your opponent",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "monster you control that is owned by your opponent",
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
    description: "This card gains 300 ATK for each monster you control that is owned by your opponent.",
  });
}, { name: "Frightfur Chimera" });
