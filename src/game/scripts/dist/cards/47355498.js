// GENERATED from 47355498.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(47355498, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Necrovalley",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All \"Gravekeeper's\" monsters gain 500 ATK and DEF. Cards in the Graveyard cannot be banished. Negate any card effect that would move a card in the Graveyard to a different place. Negate any card effect that changes Types or Attributes in the Graveyard.",
    stat: {
      atk: 500,
      def: 500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["gravekeeper's"],
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Necrovalley" });
