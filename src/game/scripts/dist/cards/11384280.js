// GENERATED from 11384280.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(11384280, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Tribute 1 monster: inflict 500 damage to your opponent.",
    condition: (g) => {
      return (len(g.monsters(g.player)) > 0);
    },
    cost: async (g) => {
      let t = await g.selectCards({
        from: g.monsters(g.player),
        title: "Select 1 monster to Tribute",
      });
      if ((len(t) === 0)) {
        return false;
      }
      g.sendToGrave(t, {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.damage(g.opponent, 500);
    },
  });
}, { name: "Cannon Soldier" });
