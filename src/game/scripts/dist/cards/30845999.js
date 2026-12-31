// GENERATED from 30845999.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(30845999, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Qlipper Launch",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Until the end of this turn, all Normal Summoned/Set \"Qli\" monsters currently on the field gain 300 ATK, but are unaffected by other Spell/Trap effects, also their effects are negated.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["qli"],
        kind: "spelltrap",
      }, t, g);
    },
  });
}, { name: "Qlipper Launch" });
