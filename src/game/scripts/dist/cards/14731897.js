// GENERATED from 14731897.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(14731897, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Select 1 monster on your side of the field. The DEF of the selected monster becomes equal to the combined original DEF of all face-up monsters on your side of the field, until the end of this turn.",
    operation: (g) => {
    },
  });
}, { name: "Unity" });
