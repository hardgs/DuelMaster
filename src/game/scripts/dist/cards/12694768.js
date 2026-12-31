// GENERATED from 12694768.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(12694768, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    description: "When this card is destroyed and sent to the Graveyard by battle, both players take 500 damage.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
      g.damage(g.player, 500);
      g.damage(g.opponent, 500);
    },
  });
}, { name: "Abaki" });
