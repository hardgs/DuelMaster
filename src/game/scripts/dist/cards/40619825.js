// GENERATED from 40619825.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(40619825, (c) => {
  const candidates = (g) => {
    return g.cards({
      player: "both",
      location: "monster",
      faceUp: true,
    });
  };
  c.activate({
    description: "Equip to 1 face-up monster. It gains 1000 ATK. If this card is sent to the Graveyard from the field, place it on top of your Deck.",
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
      atk: 1000,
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
      g.toDeck(g.card, {
        position: "top",
      });
    },
  });
}, { name: "Axe of Despair" });
