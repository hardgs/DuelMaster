// GENERATED from 40456412.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40456412, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control \"Supreme King Z-ARC\": Activate 1 of these effects (but you can only use each effect of \"Miracle of the Supreme King\" once per turn); ● Destroy 1 \"Supreme King Z-ARC\" you control, and if you do, Special Summon 1 \"Odd-Eyes\" Pendulum Monster or 1 LIGHT \"Supreme King Z-ARC\" from your Deck",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Place 1 face-up Pendulum Monster from your Extra Deck in your Pendulum Zone.", "Set 1 Quick-Play Spell directly from your Deck."], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "setCard",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              kind: "spell",
              isQuickPlay: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Miracle of the Supreme King" });
