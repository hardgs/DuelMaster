// GENERATED from 2204038.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2204038, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by your opponent's Spell effects.",
    props: ["indestructible_effect"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "attack_declared",
    description: "When an opponent's monster declares an attack: You can have this card lose exactly 1000 DEF, and if you do, your \"Valkyrie\" monsters cannot be destroyed by battle this turn.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["valkyrie"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_battle",
        dur: "end_turn",
      });
    },
  });
}, { name: "Valkyrie Brunhilde" });
