// GENERATED from 98162242.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(98162242, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    description: "When this card destroys a monster and sends it to the Graveyard as a result of battle, inflict damage to your opponent's Life Points equal to the Level of the destroyed monster x 500 points.",
    condition: (g) => {
      return kit_self_ok(g, "by");
    },
    operation: (g) => {
    },
  });
}, { name: "Needle Burrower" });
