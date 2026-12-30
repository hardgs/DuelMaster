// GENERATED from 56421754.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56421754, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by returning 1 \"U.A.\" monster you control to the hand, except \"U.A. Mighty Slugger\".",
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
    range: ["monster", "spell", "field"],
    props: ["lock_all"],
    description: "your opponent cannot activate cards or effects until the end of the Damage Step.",
  });
}, { name: "U.A. Mighty Slugger" });
