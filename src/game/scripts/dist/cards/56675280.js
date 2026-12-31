// GENERATED from 56675280.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(56675280, (c) => {
  c.ignition({
    range: ["spell", "field"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if you control a \"Performapal\", \"Magician\", or \"Odd-Eyes\" card in your other Pendulum Zone, except \"Performapal Parrotrio\": You can make this card's Pendulum Scale become 7 until the end of this turn.",
    condition: (g) => {
      return (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          names: ["performapal"],
          kind: "monster",
        },
      }, g)) > 0);
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    description: "When this card is destroyed by battle: You can Special Summon 1 \"Performapal\" monster from your Deck, except a Pendulum Monster.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["performapal"],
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
}, { name: "Performapal Parrotrio" });
