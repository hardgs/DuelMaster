// GENERATED from 9342162.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9342162, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "all",
    },
    description: "If you control a monster that is not a \"Burning Abyss\" monster, destroy this card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["If you control no Spell/Trap Cards: You can Special Summon this card from your h", "If this card is sent to the Graveyard: You can send 1 \"Burning Abyss\" Spell/Trap"], "Choose an effect");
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
            who: "me",
            where: "deck",
            filter: {
              names: ["burning abyss"],
              kind: "spelltrap",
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
}, { name: "Cagna, Malebranche of the Burning Abyss" });
