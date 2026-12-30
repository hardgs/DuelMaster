// GENERATED from 19613556.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(19613556, (c) => {
  const others = (g) => {
    return g.cards({
      player: "both",
      location: ["spell", "field"],
      filter: (x) => {
        return (x !== g.card);
      },
    });
  };
  c.activate({
    description: "Destroy all other Spell/Trap Cards on the field.",
    condition: (g) => {
      return (len(others(g)) > 0);
    },
    operation: (g) => {
      g.destroy(others(g));
    },
  });
}, { name: "Heavy Storm" });
