// GENERATED from 6112401.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(6112401, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "At One With the Sword",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Activate while the only monster you control is 1 face-up \"X-Saber\" monster. Equip this card to that monster. It gains 800 ATK. If it destroys your opponent's monster by battle, draw 1 card.",
    stat: {
      atk: 800,
    },
  });
}, { name: "At One With the Sword" });
