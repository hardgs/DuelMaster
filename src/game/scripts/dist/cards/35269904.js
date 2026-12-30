// GENERATED from 35269904.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(35269904, (c) => {
  c.activate({
    speed: 2,
    description: "Add 1 Normal Spell/Trap from your Deck to your hand (Set-from-Deck approximated).",
    condition: (g) => {
      return g.deck(g.player).some((h) => {
        let $0;
        return (T($0 = h.isSpell()) ? $0 : h.isTrap());
      });
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        let $0, $1;
        return (T($1 = (T($0 = h.isSpell()) ? h.isNormal() : $0)) ? $1 : h.isTrap());
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Take 1 Normal Spell/Trap",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "Triple Tactics Thrust" });
