// GENERATED from 79979666.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(79979666, (c) => {
  c.trigger({
    event: "summoned",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    description: "When this card is Summoned: draw 2 cards.",
    condition: (g) => {
      return g.canDraw(g.player, 2);
    },
    operation: (g) => {
      g.draw(g.player, 2);
    },
  });
}, { name: "Elemental HERO Bubbleman" });
