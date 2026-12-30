// GENERATED from 70711847.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, idx, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(70711847, (c) => {
  c.ignition({
    range: ["hand"],
    description: "Reveal this card: your opponent randomly picks 1 card from your hand to discard. If it was not this archetype, Special Summon this card.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    limit: {
      count: 1,
    },
    operation: (g) => {
      let hand = g.hand(g.player).filter((h) => {
        return (h.uid !== g.card.uid);
      });
      if (T(truthy(len(hand)))) {
        let pick = idx(hand, (g.random(len(hand)) + 1));
        g.discard(pick, {
          reason: "effect",
        });
        g.specialSummon(g.card);
      } else {
        g.specialSummon(g.card);
      }
    },
  });
}, { name: "Danger! Nessie!" });
