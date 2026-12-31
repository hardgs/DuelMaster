// GENERATED from 47121070.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(47121070, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 2,
    event: "battle_destroyed",
    mandatory: true,
    description: "When a \"Crystal Beast\" monster you control is destroyed by battle and sent to the Graveyard: Place 1 \"Crystal Beast\" monster from your Deck face-up in your Spell & Trap Card Zone as a Continuous Spell Card, then you take no Battle Damage for the rest of this turn.",
    condition: (g) => {
      return (((g.event.card != null) && (g.event.card.owner === g.player)) && kit_matches({
        names: ["crystal beast"],
        race: "Beast",
        kind: "monster",
      }, g.event.card, g));
    },
    operation: (g) => {
    },
  });
}, { name: "Crystal Pair" });
