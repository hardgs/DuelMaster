// GENERATED from 43925870.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(43925870, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each face-down Spell and Trap Card on the field.",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            kind: "spelltrap",
            faceUp: false,
          },
        }, g)));
      },
    },
  });
  c.ignition({
    range: ["hand"],
    description: "You can send 1 card from your hand to the Graveyard to select and destroy 1 face-down Spell or Trap Card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "spell",
            faceUp: false,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Windmill Genex" });
