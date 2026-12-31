// GENERATED from 38590361.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(38590361, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Spiral Fusion",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Fusion Summon 1 Dragon Fusion Monster from your Extra Deck, using monsters from your hand or field as Fusion Material. If you Special Summoned \"Gaia the Dragon Champion\" by this effect, it gains 2600 ATK, also it can make up to 2 attacks on monsters during each Battle Phase.",
    stat: {
      atk: 2600,
    },
  });
}, { name: "Spiral Fusion" });
