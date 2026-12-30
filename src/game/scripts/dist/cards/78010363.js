// GENERATED from 78010363.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(78010363, (c) => {
  c.trigger({
    event: "sent_to_grave",
    range: ["grave"],
    description: "If sent from the field to the Graveyard: add 1 monster with 1500 or less DEF from your Deck to your hand.",
    condition: (g) => {
      return ((g.event.card === g.card) && (g.event.from === "monster"));
    },
    operation: async (g) => {
      let pool = g.deck(g.player, (x) => {
        return (x.isMonster() && (x.baseDef <= 1500));
      });
      let pick = await g.selectCards({
        from: pool,
        title: "Add 1 monster with 1500 or less DEF to your hand",
      });
      if ((len(pick) > 0)) {
        g.toHand(pick);
        g.reveal(pick);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "Witch of the Black Forest" });
