// GENERATED from 13893596.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(13893596, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "attack_declared",
    mandatory: true,
    description: "When this card declares an attack: Send 1 monster from your hand or Deck to the Graveyard.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "This card gains 1000 ATK for each Normal Monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (1000 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            kind: "monster",
            isNormal: true,
          },
        }, g)));
      },
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If this face-up card would leave the field, banish it instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Exodius the Ultimate Forbidden Lord" });
