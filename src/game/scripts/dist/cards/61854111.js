// GENERATED from 61854111.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(61854111, (c) => {
  const candidates = (g) => {
    return g.cards({
      player: "both",
      location: "monster",
      faceUp: true,
      filter: (x) => {
        return (x.race === "Warrior");
      },
    });
  };
  c.activate({
    description: "Equip to 1 face-up Warrior monster. It gains 300 ATK/DEF.",
    condition: (g) => {
      return (len(candidates(g)) > 0);
    },
    target: async (g) => {
      let t = await g.selectTargets({
        from: candidates(g),
        title: "Select 1 monster to equip",
      });
      return (len(t) > 0);
    },
    operation: (g) => {
      let t = g.targets;
      if ((len(t) > 0)) {
        g.setFlag(g.card, "equip", t[0].uid);
      } else {
        g.destroy(g.card);
      }
    },
  });
  c.continuous({
    range: ["spell"],
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return (t.uid === g.flag(g.card, "equip"));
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
}, { name: "Legendary Sword" });
