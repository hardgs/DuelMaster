// GENERATED from 68811206.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(68811206, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    description: "When this card destroys a monster as a result of battle and sends it to the Graveyard, inflict damage to your opponent's Life Points equal to the ATK of the destroyed monster.",
    condition: (g) => {
      return kit_self_ok(g, "by");
    },
    operation: (g) => {
    },
  });
}, { name: "Tyler the Great Warrior" });
