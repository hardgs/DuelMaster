// GENERATED from 72302403.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';

export default defineCard(72302403, (c) => {
  c.activate({
    stays: true,
    description: "Flip all your opponent's monsters face-up. They cannot attack for 3 turns.",
    operation: (g) => {
      let $0;
      $0 = g.monsters(g.opponent);
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        if ((m.faceDown != null && m.faceDown !== false)) {
          g.flipFaceUp(m);
        }
      }
      g.setFlag(g.card, "turns", 0);
    },
  });
  c.continuous({
    range: ["spell"],
    props: ["cannot_attack"],
    appliesTo: (g, t) => {
      return ((t.controller !== g.player) && (t.location === "monster"));
    },
  });
  c.trigger({
    event: "turn_end",
    range: ["spell"],
    mandatory: true,
    description: "After your opponent's 3rd End Phase, destroy this card.",
    condition: (g) => {
      return (g.event.player === g.opponent);
    },
    operation: (g) => {
      let $0;
      let n = ((T($0 = g.flag(g.card, "turns")) ? $0 : 0) + 1);
      g.setFlag(g.card, "turns", n);
      if ((n >= 3)) {
        g.destroy(g.card);
      }
    },
  });
}, { name: "Swords of Revealing Light" });
