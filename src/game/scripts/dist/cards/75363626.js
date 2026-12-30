// GENERATED from 75363626.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(75363626, (c) => {
  c.trigger({
    range: ["grave"],
    description: "Shuffle this card into your Deck.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["destroyed", "battle_destroyed"],
      }) : $0);
    },
    mandatory: true,
    event: ["destroyed", "battle_destroyed"],
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "self",
        },
        pos: "shuffle",
      });
    },
  });
  c.continuous({
    props: ["cannot_be_attack_target"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            faceUp: true,
            names: ["madolche"],
            exclude: "madolche chouxvalier",
          },
        },
      });
    },
    description: "Your opponent cannot target face-up \"Madolche\" monsters for attacks, except \"Madolche Chouxvalier\".",
  });
}, { name: "Madolche Chouxvalier" });
