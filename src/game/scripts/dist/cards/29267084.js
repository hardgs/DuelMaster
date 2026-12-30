// GENERATED from 29267084.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(29267084, (c) => {
  c.activate({
    stays: true,
    description: "Target 1 opponent monster: it loses 700 ATK and cannot attack or change its battle position while this card remains on the field.",
    condition: (g) => {
      return (len(g.monsters(g.opponentOf(g.player))) > 0);
    },
    operation: async (g) => {
      let pool = g.monsters(g.opponentOf(g.player));
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Target 1 opponent monster",
      });
      if (!(T(truthy(len(ts))))) {
        return;
      }
      g.setFlag(g.card, "lockUid", ts[0].raw.instanceId);
      g.addProp(ts[0], "cannot_attack", {
        duration: "permanent",
      });
      g.addProp(ts[0], "cannot_change_position", {
        duration: "permanent",
      });
      g.modifyStat(ts[0], {
        atk: -700,
      }, {
        duration: "permanent",
      });
    },
  });
  c.trigger({
    event: "destroyed",
    range: ["spell"],
    mandatory: true,
    description: "When the locked monster is destroyed: destroy this card.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = truthy((T($0 = truthy(g.eventCard)) ? g.eventCard.raw : $0))) ? (g.eventCard.raw.instanceId === g.flag(g.card, "lockUid")) : $1);
    },
    operation: (g) => {
      g.destroy(g.card);
    },
  });
}, { name: "Shadow Spell" });
