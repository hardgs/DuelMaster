// GENERATED from 3370104.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(3370104, (c) => {
  c.trigger({
    event: "battle_destroyed",
    range: ["grave"],
    description: "When destroyed by battle and sent to the GY: draw 1 card.",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    operation: (g) => {
      if (g.canDraw(g.player, 1)) {
        g.draw(g.player, 1);
      }
    },
  });
}, { name: "Cyber Phoenix" });
