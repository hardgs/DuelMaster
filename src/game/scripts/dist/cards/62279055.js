// GENERATED from 62279055.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(62279055, (c) => {
  c.trigger({
    event: "attack_declared",
    speed: 2,
    description: "When an opponent monster declares an attack: negate the attack, and inflict damage to your opponent equal to its ATK.",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.controller !== g.player) : $0);
    },
    operation: (g) => {
      let $0, $1;
      let atk;
      if (T(truthy(g.eventCard))) {
        atk = tonum((T($1 = (T($0 = truthy(g.eventCard.atk)) ? g.eventCard.atk : $0)) ? $1 : 0));
      } else {
        atk = 0;
      }
      g.negateAttack();
      if (true) {
        g.damage(g.opponentOf(g.player), atk);
      } else {
        g.heal(g.player, atk);
      }
    },
  });
}, { name: "Magic Cylinder" });
