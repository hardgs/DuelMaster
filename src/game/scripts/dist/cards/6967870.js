// GENERATED from 6967870.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(6967870, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_end",
    description: "When this card inflicts Battle Damage to your opponent, you can activate 1 of these effects: ● Target 1 Spell/Trap Card on the field; destroy that target.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "spelltrap",
        who: "both",
        filter: {
          kind: "spelltrap",
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Send the top 2 cards of their Deck to the Graveyard."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "both",
            where: "deck",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Dark Scorpion - Cliff the Trap Remover" });
