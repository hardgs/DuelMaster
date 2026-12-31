// GENERATED from 21179143.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21179143, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Remove from play 1 \"Reptilianne\" monster from your Graveyard. Special Summon 2 \"Reptilianne Tokens\" (Reptile-Type/EARTH/Level 1/ATK 0/DEF 0) to your side of the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 2,
        name: "Reptilianne Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "EARTH",
      });
    },
  });
}, { name: "Reptilianne Spawn" });
