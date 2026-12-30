// GENERATED from 57882509.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(57882509, (c) => {
  c.trigger({
    event: "attack_declared",
    speed: 2,
    description: "When an opponent monster declares an attack: target it; it loses 700 ATK until the end of this turn.",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.controller !== g.player) : $0);
    },
    operation: (g) => {
      if (T(truthy(g.eventCard))) {
        g.modifyStat(g.eventCard, {
          atk: -700,
        }, {
          duration: "end_turn",
        });
      }
    },
  });
}, { name: "Mask of Weakness" });
