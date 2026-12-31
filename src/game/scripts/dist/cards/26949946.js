// GENERATED from 26949946.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(26949946, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "synchro_summoned",
    description: "When this card is Synchro Summoned: You can Tribute \"Mecha Phantom Beast Tokens\" up to the number of cards in your opponent's hand; randomly discard cards from your opponent's hand, equal to the number of Tributed monsters.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Other \"Mecha Phantom Beast\" monsters you control cannot be destroyed by battle or card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["mecha phantom beast"],
        race: "Beast",
        kind: "monster",
      }, t, g));
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If this card in its owner's possession is destroyed by your opponent (by battle or card effect): You can Set 1 Quick-Play Spell Card directly from your Deck.",
    operation: async (g) => {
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
    },
  });
}, { name: "Mecha Phantom Beast Jaculuslan" });
