// GENERATED from 81674782.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(81674782, (c) => {
  c.trigger({
    event: "sent_to_grave",
    range: ["field"],
    mandatory: true,
    description: "Any monster sent to the GY is banished instead.",
    condition: (g) => {
      let $0, $1, $2, $3, $4;
      return (T($4 = truthy((T($1 = truthy((T($0 = truthy(g.event.card)) ? g.event.card.isMonster() : $0))) ? (g.event.card.location === "grave") : $1))) ? ["monster", "spell", "field"].includes(tostr((T($3 = (T($2 = truthy(g.event.from)) ? g.event.from : $2)) ? $3 : ""))) : $4);
    },
    operation: (g) => {
      g.banish(g.event.card);
    },
  });
}, { name: "Dimensional Fissure" });
