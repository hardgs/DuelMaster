// GENERATED from 98287529.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(98287529, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "ritual_summoned",
    mandatory: true,
    description: "If this card is Ritual Summoned: Your opponent skips their next Main Phase 1.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    description: "If this card is sent from the field to the Graveyard: You can add 1 \"Dracoverlord\" monster from your Deck to your hand, except \"Amorphactor Pain, the Imagination Dracoverlord\".",
    condition: (g) => {
      let $0, $1, $2;
      return (T($2 = (T($1 = (T($0 = kit_self_ok(g, "card")) ? (g.event.from !== "hand") : $0)) ? (g.event.from !== "deck") : $1)) ? (g.event.from !== "extra") : $2);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["dracoverlord"],
            kind: "monster",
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
}, { name: "Amorphactor Pain, the Imagination Dracoverlord" });
