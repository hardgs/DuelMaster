// GENERATED from 19508728.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(19508728, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "activated",
    description: "If the equipped monster battles your opponent's monster, during damage calculation: The equipped monster's ATK/DEF become equal to the ATK or DEF (whichever is higher) of the opponent's battling monster +100, during damage calculation only. If this face-up card is sent from the field to the GY: Pay ",
    operation: (g) => {
    },
  });
}, { name: "Moon Mirror Shield" });
