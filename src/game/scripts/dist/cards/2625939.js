// GENERATED from 2625939.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2625939, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 2,
    event: "attack_declared",
    description: "When an opponent's monster declares a direct attack, while you have 3 or more Cyberse monsters in your GY: Negate the attack, then, you can Special Summon up to 3 \"Spool Tokens\" (Cyberse/LIGHT/Level 1/ATK 0/DEF 0) in Defense Position. These Tokens cannot be Tributed for a Tribute Summon.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "up to 3 \"Spool Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "LIGHT",
        pos: "defense",
      });
    },
  });
}, { name: "Spool Code" });
