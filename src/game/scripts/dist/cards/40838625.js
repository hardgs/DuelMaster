// GENERATED from 40838625.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(40838625, (c) => {
  c.trigger({
    event: "attack_declared",
    speed: 2,
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.controller !== g.player) : $0);
    },
    operation: (g) => {
      let $0;
      $0 = g.monsters(g.opponentOf(g.player)).filter((h) => {
        return h.inAttackPosition();
      });
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        g.changePosition(m, "facedown");
      }
    },
    description: "When an opponent monster declares an attack: change all their Attack Position monsters to face-down Defense Position.",
  });
}, { name: "Quaking Mirror Force" });
