// GENERATED from 17418744.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(17418744, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 2 \"Photon Tokens\" (Thunder-Type/LIGHT/Level 4/ATK 2000/DEF 0) in Defense Position. These Tokens cannot attack or be used as Synchro Material Monsters. You cannot Summon other monsters the turn you activate this card, except for LIGHT monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 2,
        name: "Photon Tokens",
        atk: 0,
        def: 0,
        level: 4,
        attribute: "LIGHT",
        pos: "defense",
      });
    },
  });
}, { name: "Photon Sanctuary" });
