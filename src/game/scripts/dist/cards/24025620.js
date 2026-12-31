// GENERATED from 24025620.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(24025620, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "destroyed",
    description: "When this card you control is destroyed by battle and sent to your Graveyard, you can halve the current ATK of 1 face-up monster your opponent controls, until the End Phase.",
    operation: (g) => {
    },
  });
}, { name: "Twin-Shield Defender" });
