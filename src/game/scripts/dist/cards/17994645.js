// GENERATED from 17994645.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(17994645, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "synchro_summoned",
    mandatory: true,
    description: "If this card is Synchro Summoned using a \"Blackwing\" monster as Material, it is treated as a Tuner while face-up on the field.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Twice per turn, this card cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
}, { name: "Assault Blackwing - Sayo the Rain Hider" });
