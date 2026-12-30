// GENERATED from 3825890.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op } from '../kit.js';

export default defineCard(3825890, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Tribute Summon this card by Tributing 1 \"Gravekeeper's\" monster.",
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
    stat: {
      atk: (g, t) => {
        return (200 * kit_count_per(g, {
          text: "\"gravekeeper's\" monster in your graveyard",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "\"gravekeeper's\" monster in your graveyard",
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
    description: "This card gains 200 ATK for each \"Gravekeeper's\" monster in your Graveyard.",
  });
}, { name: "Gravekeeper's Visionary" });
