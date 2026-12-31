// GENERATED from 37260946.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok, kit_target } from '../kit.js';

export default defineCard(37260946, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "If this card is Special Summoned: You can target 1 face-up monster on the field; treat it as a Tuner until the end of this turn.",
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
        },
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can target 1 Synchro Monster on the field; equip this card from your field or GY to it.",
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
          isSynchro: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Morphtronic Earfon" });
