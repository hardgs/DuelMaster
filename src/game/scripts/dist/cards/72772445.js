// GENERATED from 72772445.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(72772445, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "All Rock-Type monsters on the field gain 500 ATK. If a \"Triamid\" monster you control battles, your opponent's cards and effects cannot be activated until the end of the Damage Step.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["triamid"],
        race: "Rock",
        kind: "monster",
      }, t, g);
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this face-up card in the Field Zone is sent to the Graveyard: You can Special Summon 1 \"Triamid\" monster from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["triamid"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Triamid Kingolem" });
