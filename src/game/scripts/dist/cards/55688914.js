// GENERATED from 55688914.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(55688914, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your opponent's turn, if you control no monsters, or only \"Vanquish Soul\" monsters, in your Main Monster Zone (Quick Effect): You can Special Summon this card from your hand.",
    condition: (g) => {
      return (((len(g.monsters(g.player)) === 0) && !((g.isMyTurn != null && g.isMyTurn !== false))) && (g.freeMonsterZones(g.player) > 0));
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
    description: "You can activate 1 of these effects, by revealing monster(s) in your hand with the listed Attribute(s); ● FIRE: This card gains 3000 DEF until the end of this turn.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["DARK & EARTH: This card gains 3000 ATK until the end of this turn."], "Choose an effect");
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
          atk: 3000,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Vanquish Soul Pluton HG" });
