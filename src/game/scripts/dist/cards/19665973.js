// GENERATED from 19665973.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(19665973, (c) => {
  c.trigger({
    event: "attack_declared",
    range: ["hand"],
    speed: 2,
    description: "When an opponent monster declares a direct attack: Special Summon this card from your hand, then stop further attacks.",
    condition: (g) => {
      return ((!(T(truthy(g.attack))) || !(T(truthy(g.attack.target)))) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      let $0;
      g.specialSummon(g.card);
      $0 = g.monsters(g.opponentOf(g.player));
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        g.addProp(m, "cannot_attack", {
          duration: "end_turn",
        });
      }
      g.log("Battle Phase ended (approximation).");
    },
  });
}, { name: "Battle Fader" });
