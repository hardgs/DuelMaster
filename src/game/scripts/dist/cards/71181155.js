// GENERATED from 71181155.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(71181155, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While this card is in the Graveyard, \"Gazelle the King of Mythical Beasts\" and all \"Phantom Beast\" monsters on the field gain 300 ATK.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["gazelle the king of mythical beasts", "phantom beast"],
        race: "Beast",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Phantom Beast Cross-Wing" });
