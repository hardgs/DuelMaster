// GENERATED from 8038143.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(8038143, (c) => {
  c.activate({
    speed: 3,
    description: "If you control a \"Galaxy-Eyes\" monster: Negate the activations of your opponent's Spell/Trap Cards and monster effects activated before this card in this Chain, and if you do, shuffle the negated cards on the field into the Deck. If you control a \"Galaxy-Eyes Tachyon Dragon\" monster, you can activate this card from your hand.",
    condition: (g) => {
      return ((!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player)) && g.chainLink.card.isMonster());
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: false,
      });
    },
  });
}, { name: "Tachyon Transmigration" });
