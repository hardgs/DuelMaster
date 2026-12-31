// GENERATED from 25171661.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(25171661, (c) => {
  c.ignition({
    range: ["hand"],
    description: "While you have no cards in your hand, if a monster you control attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    condition: (g) => {
      return (len(g.hand(g.player)) === 0);
    },
    operation: (g) => {
    },
  });
}, { name: "Infernity Dwarf" });
