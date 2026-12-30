// GENERATED from 23171610.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(23171610, (c) => {
  c.activate({
    description: "Double the ATK of all Machine monsters you control, until the end of this turn. Destroy them during the End Phase.",
    condition: (g) => {
      return (len(g.monsters(g.player).filter((h) => {
        let $0, $1;
        return (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "machine");
      })) > 0);
    },
    operation: (g) => {
      let $0;
      let ms = g.monsters(g.player).filter((h) => {
        let $0, $1;
        return (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "machine");
      });
      $0 = ms;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        g.modifyStat(m, {
          atk: m.atk,
        }, {
          duration: "end_turn",
        });
      }
      g.setFlag(g.card, "limiter", g.turn);
    },
  });
  c.trigger({
    event: "turn_end",
    range: ["field"],
    mandatory: true,
    description: "End Phase: destroy those Machine monsters.",
    condition: (g) => {
      return (g.flag(g.card, "limiter") === g.turn);
    },
    operation: (g) => {
      g.destroy(g.monsters(g.player).filter((h) => {
        let $0, $1;
        return (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "machine");
      }));
    },
  });
}, { name: "Limiter Removal" });
