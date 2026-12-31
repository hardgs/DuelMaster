// GENERATED from 76589546.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76589546, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a monster(s) on the field is destroyed by card effect (except during the Damage Step): You can Special Summon this card from your hand, then, if 2 or more monsters on the field were destroyed by that card effect, you can Special Summon 1 \"Overflow Token\" (Dragon/DARK/Level 1/ATK 0/DEF 0).",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "this card from your hand, then, if 2 or more monsters on the field were destroyed by that card effect, you can Special Summon 1 \"Overflow",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "DARK",
      });
    },
  });
}, { name: "Overflow Dragon" });
