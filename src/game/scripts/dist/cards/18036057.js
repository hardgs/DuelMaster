// GENERATED from 18036057.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(18036057, (c) => {
  c.continuous({
    props: ["piercing"],
    appliesTo: (g, t) => {
      return (t.uid === g.card.uid);
    },
    description: "If this card attacks a Defense Position monster, inflict piercing battle damage.",
  });
  c.trigger({
    event: "damage_dealt",
    description: "If this card inflicts battle damage to your opponent: apply its bonus.",
    condition: (g) => {
      let $0, $1, $2, $3, $4, $5;
      return (T($5 = (T($2 = truthy(((g.event.by === g.card.uid) || (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0)))) ? ((g.event.by === g.card.uid) || (T($1 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $1)) : $2)) ? $5 : (T($4 = truthy((T($3 = truthy(g.attack)) ? g.attack.attacker : $3))) ? (g.attack.attacker.uid === g.card.uid) : $4));
    },
    operation: (g) => {
      g.draw(g.player, 1);
    },
  });
}, { name: "Airknight Parshath" });
