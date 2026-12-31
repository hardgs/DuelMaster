// GENERATED from 93413793.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(93413793, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control a Level 4 or lower LIGHT Beast, Plant, or Fairy monster: You can Special Summon this card from your hand.",
    condition: (g) => {
      return ((len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          race: "Beast",
          kind: "monster",
          levelMax: 4,
        },
      }, g)) > 0) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "A monster that was Synchro Summoned using this card as material gains these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Gains 500 DEF.", "Your opponent cannot target this Defense Position card with card effects."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          dur: "end_turn",
          def: 500,
        });
      }
    },
  });
}, { name: "Ukanomitsune-no-Tamayura" });
