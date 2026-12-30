// GENERATED from 97169186.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(97169186, (c) => {
  const faceUp = (x) => {
    return x.faceUp;
  };
  c.activate({
    description: "Destroy the monster your opponent controls with the highest DEF.",
    condition: (g) => {
      return (len(g.monsters(g.opponent, faceUp)) > 0);
    },
    operation: (g) => {
      let $0;
      let best = null;
      $0 = g.monsters(g.opponent, faceUp);
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        if (((best == null) || (m.def > best.def))) {
          best = m;
        }
      }
      if ((best != null && best !== false)) {
        g.destroy(best);
      }
    },
  });
}, { name: "Smashing Ground" });
