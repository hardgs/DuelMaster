// GENERATED from 6021033.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(6021033, (c) => {
  c.trigger({
    event: "special_summoned",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    description: "When this card is Special Summoned: Special Summon 1 zombie monster from your opponent's GY to your field.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && g.grave(g.opponentOf(g.player)).some((h) => {
        return h.isMonster();
      }));
    },
    operation: async (g) => {
      let pool = g.grave(g.opponentOf(g.player)).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "zombie") : $2);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Special Summon from opponent's GY",
      });
      if (T(truthy(len(ts)))) {
        g.specialSummon(ts[0], {
          player: g.player,
        });
      }
    },
  });
}, { name: "Doomkaiser Dragon" });
