// GENERATED from 65169794.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(65169794, (c) => {
  const candidates = (g) => {
    return g.cards({
      player: "both",
      location: "monster",
      faceUp: true,
    });
  };
  c.activate({
    description: "Equip to 1 face-up monster. It gains 500 ATK. If this card is sent from the field to the Graveyard: inflict 500 damage to your opponent.",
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
      atk: 500,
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
  c.trigger({
    event: "sent_to_grave",
    range: ["grave"],
    mandatory: true,
    condition: (g) => {
      return ((g.event.card === g.card) && (g.event.from === "spell"));
    },
    operation: (g) => {
      g.damage(g.opponent, 500);
    },
  });
}, { name: "Black Pendant" });
