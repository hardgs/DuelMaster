// GENERATED from 57116033.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(57116033, (c) => {
  c.trigger({
    event: "sent_to_grave",
    range: ["grave"],
    mandatory: true,
    description: "If this card is destroyed and sent to the GY: you take no battle damage for the rest of the turn.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? (g.event.from === "monster") : $1);
    },
    operation: (g) => {
      g.noBattleDamage(g.player);
    },
  });
}, { name: "Winged Kuriboh" });
