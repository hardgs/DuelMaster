// GENERATED from 21900719.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(21900719, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Twin Swords of Flashing Light - Tryce",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Send 1 card from your hand to the Graveyard; equip this card to a monster. It loses 500 ATK, but it can make a second attack during each Battle Phase.",
    stat: {
      atk: -500,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "Twin Swords of Flashing Light - Tryce" });
