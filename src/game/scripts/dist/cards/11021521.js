// GENERATED from 11021521.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(11021521, (c) => {
  c.ignition({
    range: ["monster"],
    description: "During your opponent's turn, when this card in your possession is sent to your Graveyard by an opponent's card effect: It becomes the End Phase of this turn.",
    condition: (g) => {
      return !((g.isMyTurn != null && g.isMyTurn !== false));
    },
    operation: (g) => {
    },
  });
}, { name: "Neko Mane King" });
