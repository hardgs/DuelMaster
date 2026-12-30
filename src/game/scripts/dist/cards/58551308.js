// GENERATED from 58551308.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(58551308, (c) => {
  c.trigger({
    event: "flipped",
    range: ["monster"],
    mandatory: true,
    description: "FLIP: Each player may Special Summon 1 monster from their Graveyard.",
    condition: (g) => {
      return (g.event.card === g.card);
    },
    operation: async (g) => {
      let $0;
      $0 = [g.player, g.opponent];
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const p = $0[$i3];
        let pool = g.grave(p, (x) => {
          return x.isMonster();
        });
        if (((len(pool) > 0) && (g.freeMonsterZones(p) > 0))) {
          if (await g.confirm(p, "Special Summon 1 monster from your Graveyard?")) {
            let pick = await g.selectCards({
              player: p,
              from: pool,
              title: "Select 1 monster to Special Summon",
            });
            if ((len(pick) > 0)) {
              g.specialSummon(pick[0], {
                player: p,
              });
            }
          }
        }
      }
    },
  });
}, { name: "Spear Cretin" });
