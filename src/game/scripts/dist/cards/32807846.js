// GENERATED from 32807846.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(32807846, (c) => {
  const pool = (g) => {
    return g.deck(g.player, (x) => {
      return ((x.isMonster() && (x.race === "Warrior")) && (x.level <= 4));
    });
  };
  c.activate({
    description: "Add 1 Level 4 or lower Warrior monster from your Deck to your hand.",
    condition: (g) => {
      return (len(pool(g)) > 0);
    },
    operation: async (g) => {
      let pick = await g.selectCards({
        from: pool(g),
        title: "Add 1 Warrior (Level 4 or lower) to your hand",
      });
      if ((len(pick) > 0)) {
        g.toHand(pick);
        g.reveal(pick);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "Reinforcement of the Army" });
