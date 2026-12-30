// GENERATED from 42703248.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(42703248, (c) => {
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
    description: "Return all other Spell/Trap Cards on the field to the hand.",
    condition: (g) => {
      return (len(others(g)) > 0);
    },
    operation: (g) => {
      g.toHand(others(g));
    },
  });
}, { name: "Giant Trunade" });
