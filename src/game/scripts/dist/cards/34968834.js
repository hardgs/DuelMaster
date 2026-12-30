// GENERATED from 34968834.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(34968834, (c) => {
  c.trigger({
    range: ["grave"],
    description: "Special Summon it from the Graveyard, then, if this card was discarded from your hand to your Graveyard by an opponent's card effect",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["sent_to_grave"],
        reason: "discard",
      }) : $0);
    },
    mandatory: true,
    event: "sent_to_grave",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 Fiend-Type monster from your Deck to either side of the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "both",
          where: "deck",
          filter: {
            where: "deck",
            who: "both",
            kind: "monster",
            race: "Fiend",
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
}, { name: "Lucent, Netherlord of Dark World" });
