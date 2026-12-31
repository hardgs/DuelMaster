// GENERATED from 38525760.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(38525760, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Normal Summon this card without Tributing, but its original ATK becomes 1000.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "atk",
        value: 1000,
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Your opponent cannot target this card with card effects.",
    props: ["cannot_be_targeted"],
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "destroyed",
    description: "When this card is destroyed and sent to the Graveyard: You can add 1 \"Hazy\" card from your Deck to your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["hazy"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Hazy Flame Cerbereus" });
