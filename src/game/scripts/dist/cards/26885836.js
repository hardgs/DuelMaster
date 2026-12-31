// GENERATED from 26885836.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(26885836, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "destroyed",
    description: "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can equip the destroyed monster to this card. (You can only equip 1 monster at a time to this card with this effect.) This card gains ATK equal to that equipped monster's ATK.",
    operation: (g) => {
    },
  });
}, { name: "Heroic Challenger - War Hammer" });
