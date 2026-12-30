// GENERATED from 83531441.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(83531441, (c) => {
  c.trigger({
    event: "battle_end",
    description: "After attacking: this card is changed to Defense Position and cannot change its battle position (approximation).",
    condition: (g) => {
      let $0, $1, $2, $3;
      return (T($3 = truthy((T($2 = truthy((T($1 = truthy((T($0 = truthy(g.attack)) ? g.attack.attacker : $0))) ? (g.attack.attacker.uid === g.card.uid) : $1))) ? g.card : $2))) ? g.card.onField : $3);
    },
    operation: (g) => {
      g.changePosition(g.card, "defense");
      g.addProp(g.card, "cannot_change_position", {
        duration: "end_turn",
      });
    },
  });
}, { name: "Dante, Traveler of the Burning Abyss" });
