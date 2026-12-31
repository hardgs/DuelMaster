// GENERATED from 80549379.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(80549379, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "destroyed",
    description: "If this face-up card is destroyed while in the Monster Card Zone, you can equip it to 1 face-up Winged Beast-Type \"Dragunity\" monster you control, instead of sending it to the Graveyard.",
    operation: (g) => {
    },
  });
}, { name: "Dragunity Javelin" });
