// GENERATED from 98745000.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(98745000, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_destroyed",
    description: "When this card destroys 1 monster on your opponent's side of the field and sends it to your opponent's Graveyard as a result of battle, you can then return the card to the top of your opponent's Deck.",
    condition: (g) => {
      return kit_self_ok(g, "by");
    },
    operation: (g) => {
    },
  });
}, { name: "Mystical Knight of Jackal" });
