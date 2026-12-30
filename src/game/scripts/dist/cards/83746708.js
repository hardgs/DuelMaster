// GENERATED from 83746708.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(83746708, (c) => {
  const candidates = (g) => {
    return g.cards({
      player: "both",
      location: "monster",
      faceUp: true,
    });
  };
  c.activate({
    description: "Equip to 1 face-up monster. It gains 500 ATK/DEF for each Spell/Trap you control.",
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
      atk: (g, t) => {
        return (500 * len(g.spellTraps(g.player)));
      },
      def: (g, t) => {
        return (500 * len(g.spellTraps(g.player)));
      },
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
}, { name: "Mage Power" });
