// GENERATED from 494922.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(494922, (c) => {
  c.continuous({
    props: ["attack_in_defense"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card can attack while in face-up Defense Position.",
  });
}, { name: "Superheavy Samurai Warlord Susanowo" });
