// GENERATED from 35480699.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(35480699, (c) => {
  c.activate({
    description: "Change all face-up monsters on the field to face-down Defense Position. During the End Phase, flip them face-up again.",
    condition: (g) => {
      return g.monsters("both").some((h) => {
        return !(T(truthy(h.raw.faceDown)));
      });
    },
    operation: (g) => {
      let $0;
      $0 = g.monsters("both").filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      });
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        g.changePosition(m, "facedown");
      }
      g.setFlag(g.card, "eclipse", g.turn);
    },
  });
  c.trigger({
    event: "turn_end",
    range: ["field"],
    mandatory: true,
    description: "End Phase: flip the face-down monsters face-up again.",
    condition: (g) => {
      return (g.flag(g.card, "eclipse") === g.turn);
    },
    operation: (g) => {
      let $0;
      $0 = g.monsters("both").filter((h) => {
        return h.raw.faceDown;
      });
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        g.flipFaceUp(m);
      }
    },
  });
}, { name: "Book of Eclipse" });
