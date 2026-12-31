// GENERATED from 17185260.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(17185260, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When this card destroys your opponent's monster and sends it to the Graveyard as a result of battle, you can select 1 face-up monster on your opponent's side of the field and flip it into face-down Defense Position.",
    operation: (g) => {
    },
  });
}, { name: "Inferno Hammer" });
