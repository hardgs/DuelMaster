// GENERATED from 73580471.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(73580471, (c) => {
  c.trigger({
    event: "summoned",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    description: "When this card is Summoned: destroy all cards on the field.",
    operation: (g) => {
      g.destroy(g.cards({
        player: "both",
        location: ["monster", "spell", "field"],
      }).filter((h) => {
        return (h.uid !== g.card.uid);
      }));
    },
  });
}, { name: "Black Rose Dragon" });
