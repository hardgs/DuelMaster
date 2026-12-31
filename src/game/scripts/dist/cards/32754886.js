// GENERATED from 32754886.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(32754886, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Black Illusion",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Until the end of this turn, all DARK Spellcaster-Type monsters with 2000 or more ATK you currently control cannot be destroyed by battle, their effects are negated, also they are unaffected by your opponent's card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Spellcaster",
        attribute: "DARK",
        kind: "monster",
        atkMin: 2000,
      }, t, g);
    },
  });
}, { name: "Black Illusion" });
