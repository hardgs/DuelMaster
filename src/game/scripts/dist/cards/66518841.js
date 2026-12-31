// GENERATED from 66518841.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(66518841, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During damage calculation, if your monster battles an opponent's monster with a higher ATK: Pay LP equal to the difference in ATK; your monster gains ATK equal to that difference +300, during damage calculation only.",
    operation: (g) => {
    },
  });
}, { name: "Prideful Roar" });
