// GENERATED from 76722334.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76722334, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "You can only use 1 of the following effects of \"Capshell\" per turn, and only once that turn.\n● If this card is Tributed: You can draw 1 card.\n● If this card is used as material for a Fusion, Synchro, or Link Summon: You can draw 1 card.\n● If this card is detached from an Xyz Monster to activate that",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Capshell" });
