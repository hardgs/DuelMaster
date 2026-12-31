// GENERATED from 94667532.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(94667532, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    description: "When this card is destroyed by battle and sent to the Graveyard, inflict 1000 damage to both players.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
      g.damage(g.player, 1000);
      g.damage(g.opponent, 1000);
    },
  });
  c.ignition({
    range: ["monster"],
    description: "When this card on the field is destroyed and sent to the Graveyard except by battle, inflict 1000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Mecha-Dog Marron" });
