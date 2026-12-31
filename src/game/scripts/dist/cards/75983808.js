// GENERATED from 75983808.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(75983808, (c) => {
  c.quick({
    range: ["hand", "set"],
    speed: 3,
    description: "When your opponent activates a card or effect that targets another card(s) you control: Return 1 of your targeted cards to the hand (if face-down, reveal it), and if you do, destroy 1 card on the field, then you can Special Summon 1 monster from your hand that mentions \"Light and Darkness Ritual\" wi",
    condition: (g) => {
      return ((g.chainLink != null) && (g.chainLink.player !== g.player));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "me",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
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
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If this card in its owner's possession is destroyed by an opponent's card: You can Special Summon 1 Ritual Monster that mentions \"Light and Darkness Ritual\" from your hand or Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["light and darkness ritual"],
            kind: "monster",
            isRitual: true,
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
}, { name: "Chaos Mystic Box" });
