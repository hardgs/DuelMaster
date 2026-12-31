// GENERATED from 65285459.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65285459, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card cannot be targeted for attacks, but does not prevent your opponent from attacking you directly.",
    props: ["cannot_be_targeted"],
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when a monster this card points to is targeted for an attack: You can negate the attack, and if you do, move that monster you control to another of your Main Monster Zones.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Sunavalon Dryanome" });
