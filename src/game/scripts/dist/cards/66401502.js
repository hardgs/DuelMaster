// GENERATED from 66401502.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(66401502, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control no monsters in your Main Monster Zone: You can Special Summon this card from your hand.",
    condition: (g) => {
      return ((len(g.monsters(g.player)) === 0) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can activate 1 of these effects, by revealing monster(s) in your hand with the listed Attribute(s); ● EARTH: This card cannot be destroyed by battle this turn.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["EARTH & FIRE: Destroy all Spells/Traps in this card's column."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Vanquish Soul Pantera" });
