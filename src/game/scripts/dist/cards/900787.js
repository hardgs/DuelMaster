// GENERATED from 900787.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(900787, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card attacks or is attacked, during the Damage Step you can remove from play 1 (only) Winged Beast-Type monster from your Graveyard, to have this card gain the ATK of that monster until the End Phase.",
    operation: (g) => {
    },
  });
}, { name: "Dragunity Knight - Gae Bulg" });
