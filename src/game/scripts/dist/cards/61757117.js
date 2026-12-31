// GENERATED from 61757117.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(61757117, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "ritual_summoned",
    mandatory: true,
    description: "When this card is Ritual Summoned, select a number of face-up cards on the field (except this card), up to the number of monsters you used for the Ritual Summon.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "While any of the selected cards are face-up on the field, this card cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
  });
}, { name: "Divine Grace - Northwemko" });
