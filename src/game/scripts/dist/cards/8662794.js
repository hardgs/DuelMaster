// GENERATED from 8662794.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(8662794, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All Link Monsters pointing to this card lose 1000 ATK, except \"Codebreaker\" Link Monsters.",
    stat: {
      atk: -1000,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["codebreaker"],
        kind: "monster",
        isLink: true,
      }, t, g);
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If a \"Codebreaker\" Link Monster(s) on the field is destroyed by battle or card effect, while this card is on the field: Destroy this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    description: "If this card is destroyed by battle or card effect: You can add 1 \"Codebreaker Zero Day\" from your Deck to your hand.",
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
            names: ["codebreaker zero day"],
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
}, { name: "Codebreaker Zero Day" });
