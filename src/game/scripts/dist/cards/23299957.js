// GENERATED from 23299957.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(23299957, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Vehicroid Connection Zone",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Fusion Summon 1 \"Vehicroid\" Fusion Monster from your Extra Deck, using monsters from your hand or field as Fusion Materials, and if you do, it cannot be destroyed by card effects, and its effects cannot be negated.",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["vehicroid"],
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Vehicroid Connection Zone" });
