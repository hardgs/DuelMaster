// GENERATED from 29185231.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(29185231, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 3,
    event: "battle_end",
    mandatory: true,
    description: "At the end of the Battle Phase: It becomes the End Phase of this turn.",
    operation: (g) => {
    },
  });
}, { name: "Parthian Shot" });
