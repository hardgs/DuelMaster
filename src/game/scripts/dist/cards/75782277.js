// GENERATED from 75782277.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(75782277, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Harpies' Hunting Ground",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All Winged Beast monsters gain 200 ATK/DEF. If any \"Harpie Lady\" or \"Harpie Lady Sisters\" is Normal or Special Summoned: The player who conducted the Summon targets 1 Spell/Trap on the field; that player destroys that target.",
    stat: {
      atk: 200,
      def: 200,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["harpie lady", "harpie lady sisters"],
        race: "Winged Beast",
        kind: "spelltrap",
        isNormal: true,
      }, t, g);
    },
  });
}, { name: "Harpies' Hunting Ground" });
