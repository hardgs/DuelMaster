// GENERATED from 28566710.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(28566710, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "This card can only be activated during your opponent's turn when your Life Points are 1000 or less. Select 1 monster on your side of the field and send all other cards on the field and in their respective owners' hands to their respective Graveyards. After that, your opponent selects and Special Sum",
    condition: (g) => {
      return !((g.isMyTurn != null && g.isMyTurn !== false));
    },
    operation: (g) => {
    },
  });
}, { name: "Last Turn" });
