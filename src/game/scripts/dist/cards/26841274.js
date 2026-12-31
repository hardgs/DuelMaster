// GENERATED from 26841274.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(26841274, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "D-Fusion",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Fusion Summon 1 Fusion Monster from your Extra Deck, using monsters you control as Fusion Material, and if you do, it cannot be destroyed by battle or card effects this turn. Only \"Destiny HERO\" monsters can be used as Fusion Material for a Fusion Summon using this card's effect.",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "D-Fusion" });
