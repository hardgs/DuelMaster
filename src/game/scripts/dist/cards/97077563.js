// GENERATED from 97077563.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len } from '../../../scripting/lua-rt.js';

export default defineCard(97077563, (c) => {
  const pool = (g) => {
    return g.grave(g.player, (x) => {
      return x.isMonster();
    });
  };
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 monster in your Graveyard; Special Summon it. Destroy it when this card leaves the field, and vice versa.",
    condition: (g) => {
      return ((g.freeMonsterZones() > 0) && (len(pool(g)) > 0));
    },
    target: async (g) => {
      let t = await g.selectTargets({
        from: pool(g),
        title: "Select 1 monster from your Graveyard",
      });
      return (len(t) > 0);
    },
    operation: (g) => {
      let t = g.targets;
      if (((len(t) > 0) && T(g.specialSummon(t[0])))) {
        g.setFlag(g.card, "equip", t[0].uid);
      } else {
        g.destroy(g.card);
      }
    },
  });
  c.trigger({
    event: "left_field",
    range: ["spell"],
    mandatory: true,
    condition: (g) => {
      return (g.event.card.uid === g.flag(g.card, "equip"));
    },
    operation: (g) => {
      g.destroy(g.card);
    },
  });
  c.trigger({
    event: "left_field",
    range: ["grave"],
    mandatory: true,
    condition: (g) => {
      return (g.event.card === g.card);
    },
    operation: (g) => {
      let m = g.find(g.flag(g.card, "equip"));
      if (((m != null && m !== false) && (m.onField != null && m.onField !== false))) {
        g.destroy(m);
      }
    },
  });
}, { name: "Call of the Haunted" });
