// GENERATED from 65150219.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(65150219, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    description: "When an opponent's monster declares an attack, if you control a \"Ninja\" monster: You can flip this card face-up; negate that attack and end the Battle Phase.",
    condition: (g) => {
      return (((g.attack != null) && (g.attack.player !== g.player)) && (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          names: ["ninja"],
          kind: "monster",
        },
      }, g)) > 0));
    },
    operation: (g) => {
    },
  });
}, { name: "Armor Ninjitsu Art of Freezing" });
