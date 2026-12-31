// GENERATED from 58346901.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(58346901, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can send 1 FIRE Warrior monster or 1 Equip Spell from your hand or face-up field to the GY; Special Summon this card from your hand as a Level 1 monster.",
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
  c.ignition({
    range: ["grave"],
    description: "If this card is in your GY: You can target 1 Warrior monster you control; equip this card to that monster you control.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          race: "Warrior",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Infernoble Knight Oliver" });
