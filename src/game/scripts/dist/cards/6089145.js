// GENERATED from 6089145.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6089145, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If \"Clear World\" is on the field: You can add 1 monster that mentions \"Clear World\" from your Deck to your hand. Monsters that mention \"Clear World\" cannot be destroyed by battle, also you take no battle damage from that battle. While you control a Level 7 or higher monster that mentions \"Clear Worl",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["clear world"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["clear world"],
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
    },
  });
}, { name: "Clear Wall" });
