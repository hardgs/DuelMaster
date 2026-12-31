// GENERATED from 3285551.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3285551, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control no \"Adventurer Token\": Special Summon 1 \"Adventurer Token\" (Fairy/EARTH/Level 4/ATK 2000/DEF 2000), then if you do not control \"Fateful Adventure\", you can place 1 \"Fateful Adventure\" from your Deck face-up in your Spell & Trap Zone. You cannot activate the effects of monsters on the ",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Adventurer",
        atk: 0,
        def: 0,
        level: 4,
        attribute: "EARTH",
      });
    },
  });
}, { name: "Rite of Aramesir" });
