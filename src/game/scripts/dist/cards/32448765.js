// GENERATED from 32448765.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(32448765, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Each time a \"Trickstar\" monster(s) is Normal or Special Summoned to a zone(s) this card points to, inflict 200 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 200,
        who: "opponent",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "\"Trickstar\" monsters this card points to cannot be destroyed by battle or card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Trickstar Holly Angel" });
