// GENERATED from 87973893.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(87973893, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Inzektor Axe - Zektahawk",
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
          names: ["inzektor"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Equip only to an \"Inzektor\" monster. It gains 1000 ATK.",
    stat: {
      atk: 1000,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "Inzektor Axe - Zektahawk" });
