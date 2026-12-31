// GENERATED from 70088809.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70088809, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a monster your opponent controls activates its effect (Quick Effect): You can reveal this card in your hand and up to 5 Synchro Monsters in your Extra Deck; apply all of these effects in sequence, based on the number revealed, also you cannot activate the effects of monsters Special Summoned fr",
    cost: (g) => {
      g.reveal([g.card]);
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["2+: Special Summon this card.", "4+: Send 1 revealed Synchro Monster to the GY.", "6: Destroy 1 monster your opponent controls."], "Choose an effect");
      if ((opt === 1)) {
        if ((g.freeMonsterZones(g.player) > 0)) {
          g.specialSummon(g.card, {
            position: "attack",
          });
        }
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
              isSynchro: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Fydraulis Harmonia" });
