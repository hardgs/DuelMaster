// GENERATED from 20932152.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(20932152, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by sending 1 monster from your hand to the GY. For a Synchro Summon, you can substitute this card for any 1 \"Synchron\" Tuner. Cannot be used as a Synchro Material, except for the Synchro Summon of a monster that lists a \"Synchron\" Tuner as material.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && (len(g.hand(g.player).filter((h) => {
        return h.isMonster();
      })) > 0));
    },
    cost: (g) => {
      let pool = g.hand(g.player).filter((h) => {
        let $0;
        return (T($0 = h.isMonster()) ? (h.uid !== g.card.uid) : $0);
      });
      if (!(T(truthy(len(pool))))) {
        return false;
      }
      g.sendToGrave(pool[0], {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.specialSummon(g.card);
    },
  });
}, { name: "Quickdraw Synchron" });
