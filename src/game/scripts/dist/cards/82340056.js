// GENERATED from 82340056.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82340056, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    mandatory: true,
    description: "When your opponent's monster declares a direct attack while you have 3000 or less LP: Negate the attack, and if you do, Special Summon 2 \"Ceremonial Tokens\" (Rock-Type/EARTH/Level 1/ATK 0/DEF 0), and if you do that, add 1 \"Earthbound Immortal\" card, \"Earthbound Revival\", or \"Roar of the Earthbound\" ",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
      await kit_op(g, {
        op: "token",
        count: 2,
        name: "Ceremonial Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "EARTH",
      });
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["earthbound immortal"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Offering to the Immortals" });
