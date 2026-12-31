// GENERATED from 23338098.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(23338098, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "synchro_summoned",
    mandatory: true,
    description: "If this card is Synchro Summoned using a \"Blackwing\" monster as Material, it is treated as a Tuner monster while face-up on the field.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each \"Blackwing\" monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["blackwing"],
            kind: "monster",
          },
        }, g)));
      },
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "destroyed",
    description: "When this card is destroyed and sent to the Graveyard: You can target 1 Winged Beast-Type Synchro Monster in your Graveyard, except \"Assault Blackwing - Chidori the Rain Sprinkling\"; Special Summon it.",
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
        where: "grave",
        who: "me",
        filter: {
          names: ["assault blackwing - chidori the rain sprinkling"],
          race: "Winged Beast",
          kind: "monster",
          isSynchro: true,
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
    },
  });
}, { name: "Assault Blackwing - Chidori the Rain Sprinkling" });
