// GENERATED from 88341502.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(88341502, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Ebon Arrow",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Select 1 face-up monster you control. Until the End Phase, it loses 500 ATK and during battle between that attacking monster and a Defense Position monster whose DEF is lower than the selected monster's ATK, inflict the difference as Battle Damage to your opponent.",
    stat: {
      atk: -500,
    },
  });
}, { name: "Ebon Arrow" });
