// GENERATED from 38505587.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(38505587, (c) => {
  c.ignition({
    range: ["monster"],
    description: "While you control \"Shining Sarcophagus\", this card cannot be destroyed by battle, also your opponent's monsters cannot target monsters for attacks, except this one.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_battle",
        dur: "end_turn",
      });
    },
  });
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "During your opponent's turn, if you control \"Shining Sarcophagus\" (Quick Effect): You can Special Summon this card from your hand.",
    condition: (g) => {
      return (!((g.isMyTurn != null && g.isMyTurn !== false)) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.trigger({
    range: ["grave", "hand"],
    speed: 1,
    event: "destroyed",
    description: "If this card is destroyed by card effect: You can Special Summon 1 \"Moremarshmallon\" from your hand, Deck, GY, or banishment, except this card, and if you do, inflict 1000 damage to your opponent.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["moremarshmallon"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Moremarshmallon" });
