// GENERATED from 62125438.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(62125438, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your Main Phase, you can Normal Summon 1 \"Synchron\" monster in addition to your Normal Summon/Set.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "(You can only gain this effect once per turn.) If another \"Synchron\" monster is sent to your Graveyard as a Synchro Material for the Synchro Summon of a Warrior or Machine-Type Synchro Monster, while you control this card: You can Special Summon 1 \"Synchron Token\" (Machine-Type/EARTH/Level 2/ATK 100",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Synchron",
        atk: 0,
        def: 0,
        level: 2,
        attribute: "EARTH",
      });
    },
  });
}, { name: "Synchron Carrier" });
