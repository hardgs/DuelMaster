// GENERATED from 20508881.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(20508881, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 2,
    event: "destroyed",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is destroyed by the effect of \"Mystical Space Typhoon\": You can Set this card. Activate 1 of these effects (but you can only use each of these effects of \"Radiant Typhoon Vision\" once per turn); ● Draw 2 cards, then if you have a \"Radiant Typhoon\" card or a Quick-Play Spell in your hand",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Add 1 \"Mystical Space Typhoon\" from your Deck or GY to your hand."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: ["deck", "grave"],
            filter: {
              names: ["mystical space typhoon"],
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "Radiant Typhoon Vision" });
