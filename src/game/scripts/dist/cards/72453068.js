// GENERATED from 72453068.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(72453068, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "activated",
    description: "If your opponent's LP is 4000 or higher, your LP become 1000 less than theirs. You can only activate 1 \"Loss Time\" per turn.",
    operation: (g) => {
    },
  });
}, { name: "Loss Time" });
