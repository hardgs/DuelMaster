// GENERATED from 51670553.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51670553, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Select 1 monster equipped with a \"Bamboo Sword\" Equip Spell Card. If it inflicts Battle Damage to your opponent while equipped with a \"Bamboo Sword\" card, they skip their next Draw Phase. Destroy this card during your second Standby Phase after activation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Soul Devouring Bamboo Sword" });
