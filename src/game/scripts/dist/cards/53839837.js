// GENERATED from 53839837.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, idx, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(53839837, (c) => {
  c.trigger({
    event: "damage_dealt",
    description: "If this card inflicts battle damage to your opponent: apply its bonus.",
    condition: (g) => {
      let $0, $1, $2, $3, $4, $5;
      return (T($5 = (T($2 = truthy(((g.event.by === g.card.uid) || (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0)))) ? ((g.event.by === g.card.uid) || (T($1 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $1)) : $2)) ? $5 : (T($4 = truthy((T($3 = truthy(g.attack)) ? g.attack.attacker : $3))) ? (g.attack.attacker.uid === g.card.uid) : $4));
    },
    operation: (g) => {
      let hand = g.hand(g.opponentOf(g.player));
      if (T(truthy(len(hand)))) {
        g.discard(idx(hand, (g.random(len(hand)) + 1)), {
          reason: "effect",
        });
      }
    },
  });
}, { name: "Vampire Lord" });
