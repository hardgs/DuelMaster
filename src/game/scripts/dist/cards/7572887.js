// GENERATED from 7572887.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(7572887, (c) => {
  c.trigger({
    event: "battle_end",
    description: "After damage calculation, when this card battles an opponent monster: banish both.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = truthy((T($0 = truthy(g.attack)) ? g.attack.attacker : $0))) ? ((g.attack.attacker.uid === g.card.uid) || (g.attack.target.uid === g.card.uid)) : $1);
    },
    operation: (g) => {
      if (!(T(truthy(g.attack)))) {
        return;
      }
      let other;
      if ((g.attack.attacker.uid === g.card.uid)) {
        other = g.attack.target;
      } else {
        other = g.attack.attacker;
      }
      if (T(truthy(other))) {
        g.banish(other);
      }
      if (T(truthy(g.card))) {
        g.banish(g.card);
      }
    },
  });
}, { name: "D.D. Warrior Lady" });
