// GENERATED from 71207871.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(71207871, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    description: "If this card is destroyed by battle or card effect: You can Special Summon 1 \"Six Samurai\" monster from your Deck, except \"Secret Six Samurai - Fuma\".",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["six samurai"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "If exactly 1 \"Six Samurai\" monster you control (and no other cards) would be destroyed by card effect, you can banish this card from your GY instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Secret Six Samurai - Fuma" });
