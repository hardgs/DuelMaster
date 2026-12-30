// GENERATED from 37742478.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(37742478, (c) => {
  c.ignition({
    description: "Return this face-up card to the hand.",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.card)) ? g.card.onField : $0);
    },
    limit: {
      count: 1,
    },
    operation: (g) => {
      g.toHand(g.card);
    },
  });
}, { name: "Honest" });
