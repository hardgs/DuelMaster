// GENERATED from 30604579.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(30604579, (c) => {
  c.ignition({
    description: "Negate the effects of all face-up opponent monsters (end of turn approximation).",
    condition: (g) => {
      return (len(g.monsters(g.opponentOf(g.player)).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      })) > 0);
    },
    limit: {
      count: 1,
    },
    operation: (g) => {
      let $0;
      $0 = g.monsters(g.opponentOf(g.player)).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      });
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        g.addProp(m, "negated_effects", {
          duration: "end_turn",
        });
      }
    },
  });
}, { name: "Thor, Lord of the Aesir" });
