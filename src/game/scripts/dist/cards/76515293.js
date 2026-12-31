// GENERATED from 76515293.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(76515293, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Xing Zhen Hu",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Activate by selecting 2 Set Spell or Trap Cards on the field. The selected Spell or Trap Cards cannot be activated.",
    props: ["negate_traps"],
  });
}, { name: "Xing Zhen Hu" });
