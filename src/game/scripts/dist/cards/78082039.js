// GENERATED from 78082039.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(78082039, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Closed Forest",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All Beast-Type monsters you control gain 100 ATK for each monster in your Graveyard. Field Spell Cards cannot be activated. Field Spell Cards cannot be activated during the turn this card is destroyed.",
    stat: {
      atk: 100,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Beast",
        kind: "spell",
        isFieldSpell: true,
      }, t, g));
    },
  });
}, { name: "Closed Forest" });
