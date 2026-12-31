// GENERATED from 97462632.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(97462632, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can discard this card, then activate 1 of these effects; ● The next battle or effect damage you take this turn will become 0.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Set 1 Quick-Play Spell or Trap that mentions \"Light and Darkness Ritual\" from yo"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "setCard",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["light and darkness ritual"],
              kind: "spell",
              isRitual: true,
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
}, { name: "Griffoh" });
