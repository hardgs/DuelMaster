// GENERATED from 44508094.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(44508094, (c) => {
  c.quick({
    description: "When a card/effect that would destroy a card(s) on the field is activated: Tribute this card; negate the activation and destroy that card.",
    condition: (g) => {
      let $0, $1;
      return ((!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player)) && tostr((T($1 = (T($0 = truthy(g.chainLink.effect.description)) ? g.chainLink.effect.description : $0)) ? $1 : "")).toLowerCase().includes("destroy"));
    },
    cost: (g) => {
      g.sendToGrave(g.card, {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: true,
      });
    },
  });
}, { name: "Stardust Dragon" });
