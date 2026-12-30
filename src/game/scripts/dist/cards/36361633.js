// GENERATED from 36361633.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(36361633, (c) => {
  c.activate({
    speed: 2,
    description: "Your opponent cannot declare an attack this turn.",
    operation: (g) => {
      let $0;
      $0 = g.monsters(g.opponentOf(g.player));
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        g.addProp(m, "cannot_attack", {
          duration: "end_turn",
        });
      }
    },
  });
}, { name: "Threatening Roar" });
