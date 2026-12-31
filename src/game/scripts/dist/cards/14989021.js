// GENERATED from 14989021.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(14989021, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card cannot be Special Summoned. If you Tribute Summon this card, all Tributes must be WIND. Each player takes 1000 damage during each of their End Phases, while this card remains face-up on the field. This damage is decreased by 500 for each Spell/Trap Card the player controls.",
    operation: (g) => {
      g.damage(g.player, 1000);
      g.damage(g.opponent, 1000);
    },
  });
}, { name: "Simorgh, Bird of Divinity" });
