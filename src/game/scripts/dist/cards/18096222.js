// GENERATED from 18096222.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(18096222, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "Equip this card to a Gemini monster you control as an Equip Card. It gains 700 ATK.",
    stat: {
      atk: 700,
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 2,
    event: "destroyed",
    mandatory: true,
    description: "When this card is destroyed while equipped and sent to the Graveyard, select 1 face-up Gemini monster and treat it as an Effect Monster.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Gemini Booster" });
