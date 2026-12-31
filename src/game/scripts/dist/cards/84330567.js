// GENERATED from 84330567.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(84330567, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Other Aqua monsters you control cannot be destroyed by battle.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Aqua",
        kind: "monster",
      }, t, g));
    },
  });
  c.quick({
    range: ["monster", "hand"],
    speed: 3,
    description: "When your opponent activates a card or effect that includes an effect that Special Summons a monster(s) (Quick Effect): You can negate the activation, and if you do, destroy it, then, send 1 \"Tearlaments\" card from your hand or face-up field to the GY.",
    condition: (g) => {
      return ((g.chainLink != null) && (g.chainLink.player !== g.player));
    },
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
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: {
            names: ["tearlaments"],
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If this Fusion Summoned card is sent to the GY by a card effect: You can Special Summon this card.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Tearlaments Rulkallos" });
