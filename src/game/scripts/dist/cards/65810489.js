// GENERATED from 65810489.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65810489, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When this face-down card is destroyed and sent to the Graveyard, Special Summon 1 \"Wicked Token\" (Fiend-Type/DARK/Level 4/ATK 1000/DEF 1000) on your side of the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Wicked",
        atk: 0,
        def: 0,
        level: 4,
        attribute: "DARK",
      });
    },
  });
}, { name: "Statue of the Wicked" });
