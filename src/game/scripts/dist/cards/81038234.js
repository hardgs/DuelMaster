// GENERATED from 81038234.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81038234, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If a \"Dream Mirror\" monster you control would be Tributed to activate its own effect, shuffle it into the Deck instead of sending it to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "During the Main Phase: You can send this face-up card to the GY; place 1 of your \"Dream Mirror of Joy\" or \"Dream Mirror of Terror\" that is banished or in your GY, face-up in your Field Zone, then you can Special Summon 1 monster from your hand that specifically lists that card you placed in its text",
    operation: async (g) => {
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
}, { name: "Dream Mirror Recap" });
