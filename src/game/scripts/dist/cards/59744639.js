// GENERATED from 59744639.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(59744639, (c) => {
  c.activate({
    speed: 2,
    description: "Change the battle positions of all face-up monsters your opponent controls.",
    operation: (g) => {
      let $0, $1, $2;
      $0 = g.monsters(g.opponentOf(g.player)).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      });
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        g.changePosition(m, (T($2 = (T($1 = m.inAttackPosition()) ? "defense" : $1)) ? $2 : "attack"));
      }
    },
  });
}, { name: "Windstorm of Etaqua" });
