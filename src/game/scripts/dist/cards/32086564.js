// GENERATED from 32086564.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(32086564, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Xyz Tribalrivals",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Face-up Xyz Monsters on the field with 2 or more Xyz Materials cannot be destroyed by card effects. After damage calculation, if an Xyz Monster you control battles an opponent's monster: Destroy that opponent's monster. That Xyz Monster must have 2 or more Xyz Materials attached to activate and to r",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
        isXyz: true,
        faceUp: true,
      }, t, g);
    },
  });
}, { name: "Xyz Tribalrivals" });
