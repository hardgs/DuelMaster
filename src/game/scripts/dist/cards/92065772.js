// GENERATED from 92065772.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(92065772, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "normal_summoned",
    mandatory: true,
    description: "When this card is Normal Summoned, select 1 unused Main Monster Zone.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Numbing Grub in the Ice Barrier" });
