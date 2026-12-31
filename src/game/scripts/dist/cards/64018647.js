// GENERATED from 64018647.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64018647, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control an \"Adventurer Token\": Special Summon up to 2 monsters from your hand and/or GY with different names (but banish them when they leave the field), then you can equip 1 Equip Spell that mentions \"Adventurer Token\" from your hand or GY to 1 monster you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "up to 2 monsters from your hand and/or GY with different names (but banish them when they leave the field), then you can equip 1 Equip Spell that mentions \"Adventurer",
        atk: 0,
        def: 0,
        level: 1,
      });
    },
  });
}, { name: "Breath of Resurrection" });
