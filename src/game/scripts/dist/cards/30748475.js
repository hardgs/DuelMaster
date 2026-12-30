// GENERATED from 30748475.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(30748475, (c) => {
  c.activate({
    speed: 2,
    description: "Change all monsters on the field to face-down Defense Position; then send all face-up monsters to the GY.",
    condition: (g) => {
      return (len(g.monsters("both")) > 0);
    },
    operation: (g) => {
      let $0;
      $0 = g.monsters("both");
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        g.changePosition(m, "facedown");
      }
      let left = g.monsters("both").filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      });
      if (T(truthy(len(left)))) {
        g.sendToGrave(left);
      }
    },
  });
}, { name: "Destructive Daruma Karma Cannon" });
