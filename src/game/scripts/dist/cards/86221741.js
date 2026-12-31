// GENERATED from 86221741.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(86221741, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by other cards' effects.",
    props: ["indestructible_effect"],
  });
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 Xyz Material from this card; for the rest of this turn, all monsters your opponent controls will lose 1000 ATK, also your opponent's cards and effects cannot be activated.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Once per turn, during the End Phase: You can make all monsters your opponent con"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: -1000,
          dur: "end_turn",
        });
        await kit_op(g, {
          op: "damage",
          n: 1000,
          who: "opponent",
        });
      }
    },
  });
}, { name: "Raidraptor - Ultimate Falcon" });
