// GENERATED from 52518793.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(52518793, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "Place 1 Counter on this card each time a monster is Special Summoned from either player's Deck. All \"Gladiator Beast\" monsters gain 100 ATK and DEF for each of these counters on this card.",
    stat: {
      atk: 100,
      def: 100,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["gladiator beast"],
        race: "Beast",
        kind: "monster",
      }, t, g);
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If this card would be destroyed by a card effect, you can discard 1 \"Colosseum - Cage of the Gladiator Beasts\" to prevent this card from being destroyed.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["colosseum - cage of the gladiator beasts"],
        },
      });
    },
  });
}, { name: "Colosseum - Cage of the Gladiator Beasts" });
