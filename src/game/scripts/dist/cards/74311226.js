// GENERATED from 74311226.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(74311226, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All Level 3 or lower Sea Serpent-Type monsters you control can attack your opponent directly.",
    props: ["direct_attack"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Sea Serpent",
        kind: "monster",
        levelMax: 3,
      }, t, g));
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    mandatory: true,
    description: "When this card is sent to the Graveyard to activate a WATER monster's effect: Add 1 Sea Serpent-Type monster from your Deck to your hand, except \"Atlantean Dragoons\".",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            race: "Sea Serpent",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Atlantean Dragoons" });
