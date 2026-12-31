// GENERATED from 51987571.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51987571, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this attacking card is destroyed by battle and sent to the Graveyard, Special Summon 2 \"Rockstone Tokens\" (Rock-Type/EARTH/Level 1/ATK 0/DEF 0).",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 2,
        name: "Rockstone Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "EARTH",
      });
    },
  });
}, { name: "Rockstone Warrior" });
