// GENERATED from 100464002.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(100464002, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is in your hand and you control a Normal Monster or a Dinosaur monster: You can Special Summon this card.",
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
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is destroyed by battle or card effect and sent to the GY: You can equip this card to 1 face-up monster on the field as an Equip Spell with these effects.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["The equipped monster loses 2400 ATK.", "If the equipped monster has 2500 or more original ATK, neither player can activa"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: -2400,
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "lock",
          who: "both",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Black Shasta" });
