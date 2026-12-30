// GENERATED from 34124316.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(34124316, (c) => {
  c.trigger({
    event: "flipped",
    range: ["monster"],
    mandatory: true,
    description: "FLIP: Destroy all monsters. Each player excavates 5 cards; Level 4 or lower monsters are Special Summoned, the rest go to the hand.",
    condition: (g) => {
      return (g.event.card === g.card);
    },
    operation: (g) => {
      let $0, $1;
      g.destroy(g.cards({
        player: "both",
        location: "monster",
      }));
      $0 = [g.player, g.opponent];
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const p = $0[$i3];
        let top = g.deckTop(p, 5);
        g.reveal(top);
        $1 = top;
        for (let $i4 = 0; $i4 < $1.length; $i4++) {
          const _$2 = $i4 + 1; const found = $1[$i4];
          if (((found.isMonster() && (found.level <= 4)) && (g.freeMonsterZones(p) > 0))) {
            g.specialSummon(found, {
              player: p,
              position: "attack",
            });
          } else {
            g.toHand(found);
          }
        }
      }
    },
  });
}, { name: "Cyber Jar" });
