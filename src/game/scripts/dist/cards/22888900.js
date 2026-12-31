// GENERATED from 22888900.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(22888900, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If you control a face-up monster that was Tribute, Ritual, or Fusion Summoned: Until the end of your opponent's next turn, neither player can Synchro or Xyz Summon, Synchro and Xyz Monsters cannot attack, also their effects are negated.",
    condition: (g) => {
      return (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          kind: "monster",
        },
      }, g)) > 0);
    },
    operation: (g) => {
    },
  });
}, { name: "Grisaille Prison" });
