// GENERATED from 66069967.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(66069967, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "flipped",
    mandatory: true,
    description: "FLIP: You can add 1 \"Prediction Princess\" monster, except \"Prediction Princess Bibliomuse\", and 1 Ritual Spell from your Deck to your hand.",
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
            names: ["prediction princess", "prediction princess bibliomuse"],
            kind: "spell",
            isRitual: true,
            exclude: "prediction princess bibliomuse",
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
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    description: "If this card is Tributed and sent to the GY: You can Special Summon this card in face-down Defense Position.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = (T($0 = kit_self_ok(g, "card")) ? (g.event.reason === "tribute") : $0)) ? (g.freeMonsterZones(g.player) > 0) : $1);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Prediction Princess Bibliomuse" });
