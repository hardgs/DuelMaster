// GENERATED from 36974120.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36974120, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_started",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card battles a monster, neither can be destroyed by that battle.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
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
    description: "During the Main Phase, if a monster(s) your opponent controls is sent to the GY: You can activate the following effect, based on where this card is at activation (but you can only use each effect of \"Vouiburial, the Dragon Undertaker\" once per turn); ● Hand: Special Summon this card.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Field: Make 1 Effect Monster your opponent controls lose 1500 ATK, then if its A"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "setStat",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          key: "atk",
          value: 0,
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
      }
    },
  });
}, { name: "Vouiburial, the Dragon Undertaker" });
