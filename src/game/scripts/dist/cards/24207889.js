// GENERATED from 24207889.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, idx, len, setIdx, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(24207889, (c) => {
  c.trigger({
    event: "special_summoned",
    range: ["spell"],
    mandatory: true,
    description: "If a player would control 2+ monsters of the same Type: the newest one is sent to the GY.",
    condition: (g) => {
      return true;
    },
    operation: (g) => {
      let $0, $1, $2, $3;
      $0 = [g.player, g.opponentOf(g.player)];
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const p = $0[$i3];
        let ms = g.monsters(p);
        let seen = {};
        let extras = [];
        $1 = ms;
        for (let $i4 = 0; $i4 < $1.length; $i4++) {
          const _$2 = $i4 + 1; const m = $1[$i4];
          let r = tostr((T($3 = (T($2 = truthy(m.race)) ? m.race : $2)) ? $3 : "")).toLowerCase();
          if ((idx(seen, r) != null)) {
            extras.push(m);
          } else {
            setIdx(seen, r, true);
          }
        }
        if (T(truthy(len(extras)))) {
          g.sendToGrave(extras);
        }
      }
    },
  });
}, { name: "There Can Be Only One" });
