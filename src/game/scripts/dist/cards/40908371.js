// GENERATED from 40908371.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(40908371, (c) => {
  c.trigger({
    event: "special_summoned",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    description: "When this card is Special Summoned: your Dragon monsters cannot be targeted until the end of the next turn.",
    operation: (g) => {
      let $0;
      $0 = g.monsters(g.player).filter((h) => {
        let $0, $1;
        return (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "dragon");
      });
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        g.addProp(m, "cannot_be_targeted", {
          duration: "end_turn",
        });
      }
    },
  });
}, { name: "Azure-Eyes Silver Dragon" });
