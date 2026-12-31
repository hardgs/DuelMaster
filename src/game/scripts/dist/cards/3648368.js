// GENERATED from 3648368.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3648368, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Once per turn, you can discard 1 card to select 1 face-down Defense Position monster your opponent controls and change it to face-up Attack Position. Flip Effects are not activated at this time.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          kind: "monster",
          faceUp: false,
        },
      });
    },
  });
}, { name: "Ally of Justice Searcher" });
