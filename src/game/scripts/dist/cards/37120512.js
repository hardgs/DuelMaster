// GENERATED from 37120512.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(37120512, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Sword of Dark Destruction",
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
          attribute: "DARK",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Equip only to a DARK monster. It gains 400 ATK and loses 200 DEF.",
    stat: {
      atk: 400,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "Sword of Dark Destruction" });
