// GENERATED from 25524823.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(25524823, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 3 monsters or 1 \"Gravekeeper's\" monster to Tribute Summon (but not Set) this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["gravekeeper's"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 3,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "tribute_summoned",
    description: "When this card is Tribute Summoned: You can activate any of these effects, and resolve in sequence, up to the number of \"Gravekeeper's\" monsters Tributed for its Summon; ● This card gains ATK equal to the combined Levels that all monsters Tributed for its Tribute Summon had on the field x 100.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Destroy all Set monsters your opponent controls.", "All monsters your opponent currently controls lose 2000 ATK/DEF."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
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
        });
      }
      if ((opt === 2)) {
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
          atk: -2000,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Gravekeeper's Oracle" });
