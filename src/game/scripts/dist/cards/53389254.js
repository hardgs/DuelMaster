// GENERATED from 53389254.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(53389254, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "synchro_summoned",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Synchro Summoned using a \"Blackwing\" monster as Material, it is treated as a Tuner while face-up on the field.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["When this card is Synchro Summoned: You can target 1 \"Assault Blackwing\" monster", "During your Main Phase, if this card is in the Graveyard because it was sent the"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "attack",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "me",
            where: "grave",
            filter: {
              names: ["assault blackwing - sohaya the rain storm"],
              excludeSelf: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        if ((g.freeMonsterZones(g.player) > 0)) {
          g.specialSummon(g.card, {
            position: "attack",
          });
        }
      }
    },
  });
}, { name: "Assault Blackwing - Sohaya the Rain Storm" });
