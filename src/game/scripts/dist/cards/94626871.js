// GENERATED from 94626871.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(94626871, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Each time a monster(s) this card points to is destroyed by battle or card effect and sent to the GY, inflict 200 damage to your opponent.",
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
    description: "Each time your opponent takes damage by a \"Trickstar\" monster's effect: Face-up monsters they control lose 200 ATK for each monster this card points to, until the end of this turn.",
    stat: {
      atk: -200,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        names: ["trickstar"],
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Trickstar Black Catbat" });
