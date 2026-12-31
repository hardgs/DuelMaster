// GENERATED from 78225596.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(78225596, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This linked card cannot be targeted by your opponent's card effects, or their monsters' attacks.",
    props: ["cannot_be_targeted"],
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if an \"Appliancer\" Link Monster(s) you control that is not co-linked to this card is destroyed by battle or card effect: You can draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Appliancer Celtopus" });
