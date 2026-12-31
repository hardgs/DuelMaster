// GENERATED from 32437102.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(32437102, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "This card can only be used to equip Warrior-Type monsters. The equipped monster is treated as Dragon-Type and increases the ATK and DEF of the equipped monster by 500 points.",
    operation: (g) => {
    },
  });
}, { name: "Dragonic Attack" });
