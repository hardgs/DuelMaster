// GENERATED from 40991587.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(40991587, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Face-up Level 3 or lower Zombie-Type monsters on the field, except \"The Lady in Wight\", cannot be destroyed by battle and are unaffected by Spell/Trap effects.",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["the lady in wight"],
        race: "Zombie",
        kind: "monster",
        levelMax: 3,
        faceUp: true,
      }, t, g);
    },
  });
}, { name: "The Lady in Wight" });
