// GENERATED from 21702241.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(21702241, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "activated",
    description: "When control of the equipped monster changes, inflict damage equal to its original ATK to its new controller.",
    operation: (g) => {
    },
  });
}, { name: "Vengeful Servant" });
