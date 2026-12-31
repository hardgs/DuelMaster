// GENERATED from 47840168.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(47840168, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    mandatory: true,
    description: "If this card is Special Summoned from the GY: This card's Level becomes 4.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        value: 4,
        dur: "permanent",
      });
    },
  });
  c.ignition({
    range: ["hand"],
    description: "If you control \"Right-Hand Shark\", and this card is in your hand or GY: You can Special Summon this card, but banish it when it leaves the field.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["This card cannot be destroyed by card effects."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "indestructible_effect",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Left-Hand Shark" });
