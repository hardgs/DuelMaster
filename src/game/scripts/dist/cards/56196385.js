// GENERATED from 56196385.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(56196385, (c) => {
  c.ignition({
    range: ["grave", "banished"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can banish any number of Beast, Beast-Warrior, and/or Winged Beast monsters in your GY; Special Summon 1 Beast, Beast-Warrior, or Winged Beast Link Monster from your Extra Deck, with Link Rating equal to the number banished, also you can only use Beast, Beast-Warrior, and Winged Beast monsters a",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            race: "Winged Beast",
            kind: "monster",
            isLink: true,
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
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is sent to the GY: You can send 1 \"Tri-Brigade\" card from your Deck to the GY, except \"Tri-Brigade Kitt\".",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["tri-brigade"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Tri-Brigade Kitt" });
