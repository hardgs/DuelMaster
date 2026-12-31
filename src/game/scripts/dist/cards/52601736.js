// GENERATED from 52601736.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(52601736, (c) => {
  c.ignition({
    range: ["spell", "field"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "While this card is equipped to a monster: You can send this Equip Card to the Graveyard; the monster it was equipped to can attack your opponent directly this turn.",
    condition: (g) => {
      return (g.flag(g.card, "equip") != null);
    },
    operation: (g) => {
    },
  });
}, { name: "Inzektor Hopper" });
