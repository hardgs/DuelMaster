// GENERATED from 3775068.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(3775068, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    mandatory: true,
    description: "If this card is Special Summoned from the hand: Inflict 800 damage to your opponent.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 800,
        who: "opponent",
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "If this card in your possession is sent to your Graveyard by your opponent's card (by battle or card effect): You can target up to 3 \"Cubic\" monsters in your Graveyard; Special Summon them, then you can add 1 \"Cubic\" card from your Deck or Graveyard to your hand.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 3,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["cubic"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "grave"],
          filter: {
            names: ["cubic"],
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
}, { name: "Indiora Doom Volt the Cubic Emperor" });
