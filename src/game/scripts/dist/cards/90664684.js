// GENERATED from 90664684.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(90664684, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Your opponent cannot target \"Ryu-Ge\" monsters you control with card effects. If a \"Ryu-Ge\" Pendulum Monster is in your field or face-up Extra Deck: You can shuffle 2 \"Ryu-Ge\" monsters from your hand, GY, and/or banishment into the Main Deck, then target 1 monster on the field; destroy it.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 2,
    event: "destroyed",
    description: "If this card is destroyed: You can Set 1 non-Continuous \"Ryu-Ge\" Trap from your Deck, GY, or banishment.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["ryu-ge"],
            kind: "trap",
            isContinuous: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Ryu-Ge End" });
