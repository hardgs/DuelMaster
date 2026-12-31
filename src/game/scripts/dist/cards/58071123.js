// GENERATED from 58071123.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(58071123, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    description: "If this card is destroyed by battle with a Pyro monster and sent to the GY: Each player takes 800 damage.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
      g.damage(g.player, 800);
      g.damage(g.opponent, 800);
    },
  });
}, { name: "Oxygeddon" });
