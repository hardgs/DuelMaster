// GENERATED from 55725117.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(55725117, (c) => {
  c.trigger({
    event: "sent_to_grave",
    range: ["grave"],
    description: "If sent to the GY as material: gain 1000 LP.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? (g.event.from === "monster") : $1);
    },
    operation: (g) => {
      g.heal(g.player, 1000);
    },
  });
}, { name: "Prank-Kids Dropsies" });
