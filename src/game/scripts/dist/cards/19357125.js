// GENERATED from 19357125.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(19357125, (c) => {
  c.continuous({
    stat: {
      atk: 400,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 400 ATK.",
  });
  c.ignition({
    range: ["monster"],
    description: "You can send this card to the Graveyard to destroy all face-down monsters your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Dark Hunter" });
