// GENERATED from 11845050.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(11845050, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "normal_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is Normal Summoned: You can add 1 \"Left-Hand Shark\" from your Deck to your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["left-hand shark"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is in your GY and you control no monsters: You can Special Summon this card, but banish it when it leaves the field.",
    condition: (g) => {
      return ((len(g.monsters(g.player)) === 0) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["This card cannot be destroyed by battle."], "Choose an effect");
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
          prop: "indestructible_battle",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Right-Hand Shark" });
