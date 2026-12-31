// GENERATED from 4628897.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4628897, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when your opponent activates a Spell/Trap Card, or monster effect: You can negate the activation, and if you do, destroy that card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
      await kit_op(g, {
        op: "destroy",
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
    range: ["hand"],
    description: "If this face-up card in its owner's control leaves the field because of an opponent's card effect: You can Special Summon both 1 \"Valkyrion the Magna Warrior\" and 1 \"Berserkion the Electromagna Warrior\" from your hand and/or Deck, ignoring their Summoning conditions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["valkyrion the magna warrior", "berserkion the electromagna warrior"],
            race: "Warrior",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Imperion Magnum the Superconductive Battlebot" });
