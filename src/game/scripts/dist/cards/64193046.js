// GENERATED from 64193046.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64193046, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If a \"Superheavy Samurai\" monster(s) you control would be destroyed by battle or card effect, you can destroy 1 \"Superheavy Samurai\" card you control instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["superheavy samurai"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.quick({
    range: ["monster"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if your opponent activates a Spell/Trap Card or effect (except during the Damage Step): You can draw until you have 3 cards in your hand.",
    condition: (g) => {
      return ((((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.chainLink.card != null)) && g.chainLink.card.isSpell());
    },
    operation: (g) => {
    },
  });
}, { name: "Superheavy Samurai Brave Masurawo" });
