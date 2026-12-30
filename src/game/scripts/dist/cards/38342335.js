// GENERATED from 38342335.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(38342335, (c) => {
  c.trigger({
    event: "summoned",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    description: "When this card is Summoned: draw 1 card.",
    condition: (g) => {
      return g.canDraw(g.player, 1);
    },
    operation: (g) => {
      g.draw(g.player, 1);
    },
  });
}, { name: "Knightmare Unicorn" });
