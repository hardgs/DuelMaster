// GENERATED from 22567609.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(22567609, (c) => {
  c.trigger({
    event: "battle_destroyed",
    range: ["grave"],
    description: "When destroyed by battle: gain 1000 LP, then Special Summon up to 2 copies from your Deck.",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    operation: (g) => {
      let $0;
      g.heal(g.player, 1000);
      let copies = g.deck(g.player).filter((h) => {
        return (h.id === 22567609);
      }).slice(0, Math.min(2, g.freeMonsterZones(g.player)));
      $0 = copies;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const cp = $0[$i3];
        g.specialSummon(cp, {
          position: "defense",
        });
      }
    },
  });
}, { name: "Nimble Momonga" });
