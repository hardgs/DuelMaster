// GENERATED from 56120475.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(56120475, (c) => {
  c.trigger({
    event: "attack_declared",
    speed: 2,
    description: "When an opponent monster declares an attack: target the attacking monster; destroy it.",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.controller !== g.player) : $0);
    },
    operation: (g) => {
      if (T(truthy(g.eventCard))) {
        g.destroy(g.eventCard);
      }
    },
  });
}, { name: "Sakuretsu Armor" });
