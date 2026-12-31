// GENERATED from 50604950.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50604950, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks an opponent's monster, this card gains 300 ATK during the Damage Step only.",
    stat: {
      atk: 300,
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If this card is attacked by an opponent's monster, this card loses 500 ATK during the Damage Step only.",
    stat: {
      atk: -500,
    },
  });
  c.ignition({
    range: ["monster"],
    description: "When this card is selected as an attack target, you can Tribute another \"Saber\" monster to negate the attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["saber"],
            kind: "monster",
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "X-Saber Galahad" });
