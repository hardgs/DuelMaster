// GENERATED from 24212820.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(24212820, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Send 1 \"Phantom Knights\" Spell/Trap from your Deck to the GY. When an opponent's monster declares a direct attack while you control no cards and this card is in your GY: Special Summon this card in Defense Position as an Effect Monster (Warrior/DARK/Level 4/ATK 300/DEF 600), but banish it when it le",
    condition: (g) => {
      return (((len(g.monsters(g.player)) === 0) && (len(g.spellTraps(g.player)) === 0)) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: async (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "defense",
        });
      }
      await kit_op(g, {
        op: "banish",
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
        def: 300,
      });
    },
  });
}, { name: "The Phantom Knights of Dark Gauntlets" });
