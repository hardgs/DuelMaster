// GENERATED from 60800381.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(60800381, (c) => {
  c.trigger({
    event: "special_summoned",
    description: "If this card is Special Summoned: it gains ATK equal to the total ATK of all matching monsters you control.",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    operation: (g) => {
      let total = g.monsters(g.player).filter((h) => {
        let $0, $1;
        return ((h.uid !== g.card.uid) && (tonum((T($1 = (T($0 = truthy(h.level)) ? h.level : $0)) ? $1 : 0)) <= 2));
      }).reduce((s, h) => {
        let $0, $1;
        return (s + tonum((T($1 = (T($0 = truthy(h.atk)) ? h.atk : $0)) ? $1 : 0)));
      }, 0);
      if (T(truthy(total))) {
        g.modifyStat(g.card, {
          atk: total,
        }, {
          duration: "permanent",
        });
      }
    },
  });
}, { name: "Junk Warrior" });
