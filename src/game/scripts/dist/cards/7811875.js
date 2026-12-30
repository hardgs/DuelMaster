// GENERATED from 7811875.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(7811875, (c) => {
  c.trigger({
    event: "summoned",
    speed: 3,
    description: "Activate by sending 1 face-up Synchro Monster you control to the Graveyard when your opponent Summons a monster. Negate the Summon and destroy that card. Your opponent cannot Summon a monster until the End Phase of this turn.",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.controller !== g.player) : $0);
    },
    operation: (g) => {
      if (T(truthy(g.eventCard))) {
        g.destroy(g.eventCard);
      }
    },
  });
}, { name: "Gravity Collapse" });
