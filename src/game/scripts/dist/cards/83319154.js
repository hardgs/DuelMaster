// GENERATED from 83319154.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83319154, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When your opponent activates a monster effect on the field, except monsters that were Summoned this turn: Negate that activation, then you can banish (face-down) all face-up monsters your opponent controls, except monsters Summoned this turn.",
    condition: (g) => {
      return ((((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.chainLink.card != null)) && g.chainLink.card.isMonster());
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: false,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        faceDown: true,
      });
    },
  });
  c.activate({
    range: ["set"],
    speed: 3,
    description: "If this Set card in its owner's control is destroyed by an opponent's card effect: You can Set 1 Trap from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "trap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Annihilate Retroglight" });
