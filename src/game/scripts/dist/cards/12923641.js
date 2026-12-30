// GENERATED from 12923641.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(12923641, (c) => {
  c.activate({
    stays: true,
    description: "Change all monsters your opponent controls to face-down Defense Position. Destroy this card during your 2nd Standby Phase after activation.",
    operation: (g) => {
      let $0;
      $0 = g.monsters(g.opponentOf(g.player)).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      });
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        g.changePosition(m, "facedown");
      }
      g.setFlag(g.card, "concealTurn", g.turn);
    },
  });
  c.trigger({
    event: "phase_start",
    range: ["field"],
    mandatory: true,
    description: "2nd Standby Phase: destroy this card.",
    condition: (g) => {
      let $0;
      return (T($0 = truthy((((g.event.phase === "standby") && (g.event.player === g.player)) && g.flag(g.card, "concealTurn")))) ? (g.turn >= (g.flag(g.card, "concealTurn") + 2)) : $0);
    },
    operation: (g) => {
      g.destroy(g.card);
    },
  });
}, { name: "Swords of Concealing Light" });
