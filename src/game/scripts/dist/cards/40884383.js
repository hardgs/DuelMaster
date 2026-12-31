// GENERATED from 40884383.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(40884383, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "flip_summoned",
    description: "When this card is Flip Summoned, you can equip 1 Equip Spell Card in your Graveyard to this card.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Chopman the Desperate Outlaw" });
