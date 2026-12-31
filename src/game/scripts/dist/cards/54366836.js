// GENERATED from 54366836.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54366836, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When you take battle damage from battles involving this card: Inflict damage to your opponent equal to the amount of battle damage you took.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damagePer",
        who: "opponent",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "atk",
        mult: 1,
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_started",
    description: "If this card battles an opponent's monster, during damage calculation (in either player's turn): You can detach 1 Xyz Material from this card; your opponent takes any battle damage you would have taken from that battle.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: (g) => {
    },
  });
}, { name: "Number 54: Lion Heart" });
