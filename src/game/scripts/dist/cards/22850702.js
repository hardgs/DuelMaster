// GENERATED from 22850702.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(22850702, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "If this card is Special Summoned: You can target 1 card on the field; banish it.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: [],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "This card gains these effects based on the original Attributes of materials used for its Synchro Summon.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["LIGHT: Synchro Monsters you control are unaffected by monster effects activated ", "DARK: Monsters you control cannot be destroyed by battle."], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              attribute: "DARK",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "indestructible_battle",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Chaos Angel" });
