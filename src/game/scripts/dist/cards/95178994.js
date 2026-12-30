// GENERATED from 95178994.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(95178994, (c) => {
  c.trigger({
    event: "sent_to_grave",
    range: ["grave"],
    description: "If destroyed by battle: inflict 500 damage to your opponent, then Special Summon any number of Giant Germ from your Deck.",
    condition: (g) => {
      return (((g.event.card === g.card) && (g.event.reason === "battle")) && (g.event.from === "monster"));
    },
    operation: (g) => {
      let $0;
      g.damage(g.opponent, 500);
      $0 = g.deck(g.player, (x) => {
        return (x.name === "Giant Germ");
      });
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        if ((g.freeMonsterZones() > 0)) {
          g.specialSummon(m);
        }
      }
      g.shuffle(g.player);
    },
  });
}, { name: "Giant Germ" });
